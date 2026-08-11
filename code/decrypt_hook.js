/*
 * Frida Script cho SketchUp / RubyEncoder rgloader — v4
 * Mục tiêu: DUMP đúng buffer AST đã giải mã cho MỖI file .rb (bỏ qua khóa Blowfish).
 *
 * Đã xác nhận (v3): buffer AST là buffer có NHIỀU chuỗi định danh in được liên tiếp
 * (vd: ScalePlusPlus, refresh_workspace, attr_accessor...). Buffer mã hóa/nén và GC page
 * gần như không có chuỗi dài -> lọc bằng "điểm định danh" thay vì tỷ lệ ascii.
 *
 * Mỗi lần RGLoader_load chạy = 1 file .rb. Ta lưu:
 *   - astN_callX_sz....bin  : buffer AST (ứng viên)
 *   - inputX.b64.txt        : base64 đầu vào (để map ra tên file offline)
 */

const RVA_RGLOADER_LOAD = 0x16b0;   // RGLoader_load trong rgloader32.mingw.x64.so (Ruby 3.2 x64)
const OUT_DIR   = "E:\\D\\captured";
const MIN_SIZE  = 1024;             // bỏ qua buffer nhỏ (node Ruby 528B...)
const CAP_SIZE  = 16 * 1024 * 1024;
const MAX_DUMPS = 300;
const PER_CALL_CAP = 6;             // tối đa 6 dump/1 file (chống flood)
const ID_SCORE_MIN = 8;             // cần >= 8 chuỗi in-được dài >=6 mới coi là plaintext/AST

let inLoad = false, callSeq = 0, dumpSeq = 0, perCall = 0;
const liveAllocs = new Map();
const hookedModules = new Set();

// ---- phân tích nội dung buffer ----
function scanText(bytes) {
    // trả về {maxRun, idScore, isBootstrap}
    let run = 0, maxRun = 0, idScore = 0;
    const n = Math.min(bytes.length, 65536);
    for (let i = 0; i < n; i++) {
        const b = bytes[i];
        const printable = (b >= 32 && b < 127);
        if (printable) { run++; if (run > maxRun) maxRun = run; }
        else { if (run >= 6) idScore++; run = 0; }
    }
    if (run >= 6) idScore++;
    // stub bootstrap RubyEncoder (giống nhau mọi call) -> bỏ
    let head = "";
    for (let i = 0; i < Math.min(40, bytes.length); i++) head += String.fromCharCode(bytes[i]);
    const isBootstrap = head.indexOf("# RubyEncoder") === 0 || head.indexOf("defined?(RGLoader") >= 0;
    return { maxRun: maxRun, idScore: idScore, isBootstrap: isBootstrap };
}

function readRubyString(valPtr) {
    try {
        if (!valPtr || valPtr.isNull()) return null;
        const flags = valPtr.readU64();
        if ((flags.and(0x1f)).toNumber() !== 0x05) return null;
        const NOEMBED = 0x2000;
        let dataPtr, len;
        if ((flags.and(NOEMBED)).toNumber() !== 0) { len = valPtr.add(16).readU64().toNumber(); dataPtr = valPtr.add(24).readPointer(); }
        else { len = (flags.shr(14).and(0x1f)).toNumber(); dataPtr = valPtr.add(16); }
        if (len <= 0 || len > 50 * 1024 * 1024) return null;
        return dataPtr.readUtf8String(len);
    } catch (e) { return null; }
}

function maybeDump(ptr, size, tag) {
    if (dumpSeq >= MAX_DUMPS || perCall >= PER_CALL_CAP) return;
    try {
        const n = Math.min(size, CAP_SIZE);
        const ab = ptr.readByteArray(n);
        if (!ab) return;
        const bytes = new Uint8Array(ab);
        const info = scanText(bytes);
        if (info.isBootstrap) return;            // bỏ stub
        if (info.idScore < ID_SCORE_MIN) return; // không đủ chuỗi -> không phải AST/plaintext
        const path = OUT_DIR + "\\ast" + dumpSeq + "_call" + callSeq + "_" + tag +
                     "_sz" + size + "_id" + info.idScore + ".bin";
        const f = new File(path, "wb"); f.write(ab); f.flush(); f.close();
        console.log("    [AST] call#" + callSeq + " size=" + size + " idScore=" + info.idScore +
                    " maxRun=" + info.maxRun + " -> " + path);
        dumpSeq++; perCall++;
    } catch (e) { console.error("    [dump lỗi] " + e); }
}

function findGlobalExport(name) {
    try { if (Module.findGlobalExportByName) return Module.findGlobalExportByName(name); } catch (e) {}
    try { if (Module.getGlobalExportByName) return Module.getGlobalExportByName(name); } catch (e) {}
    for (const m of Process.enumerateModules()) { try { const a = m.findExportByName(name); if (a) return a; } catch (e) {} }
    return null;
}

let allocHooksInstalled = false;
function installAllocHooks() {
    if (allocHooksInstalled) return;
    const xmalloc = findGlobalExport("ruby_xmalloc");
    const xmalloc2 = findGlobalExport("ruby_xmalloc2");
    const xrealloc = findGlobalExport("ruby_xrealloc");
    const xfree = findGlobalExport("ruby_xfree");
    if (!xmalloc || !xfree) { console.error("[-] Không tìm thấy ruby_xmalloc/ruby_xfree."); return; }
    console.log("[+] alloc hooks: xmalloc@" + xmalloc + " xfree@" + xfree);

    const onLeaveMalloc = function (retval) {
        if (inLoad && !retval.isNull() && this.size >= MIN_SIZE) liveAllocs.set(retval.toString(), this.size);
    };
    Interceptor.attach(xmalloc, { onEnter: function (a) { this.size = a[0].toInt32(); }, onLeave: onLeaveMalloc });
    if (xmalloc2) Interceptor.attach(xmalloc2, { onEnter: function (a) { this.size = a[0].toInt32() * a[1].toInt32(); }, onLeave: onLeaveMalloc });
    if (xrealloc) Interceptor.attach(xrealloc, {
        onEnter: function (a) { this.old = a[0]; this.size = a[1].toInt32(); },
        onLeave: function (r) { if (!inLoad) return; if (this.old && !this.old.isNull()) liveAllocs.delete(this.old.toString()); if (!r.isNull() && this.size >= MIN_SIZE) liveAllocs.set(r.toString(), this.size); }
    });
    Interceptor.attach(xfree, {
        onEnter: function (a) {
            if (!inLoad) return;
            const key = a[0].toString();
            if (liveAllocs.has(key)) { maybeDump(a[0], liveAllocs.get(key), "freed"); liveAllocs.delete(key); }
        }
    });
    allocHooksInstalled = true;
}

function saveInputB64(s) {
    try { const p = OUT_DIR + "\\input" + callSeq + ".b64.txt"; const f = new File(p, "w"); f.write(s); f.flush(); f.close(); }
    catch (e) {}
}

function hookLoad(mod) {
    if (hookedModules.has(mod.name)) return;
    hookedModules.add(mod.name);
    installAllocHooks();
    const loadAddr = mod.base.add(RVA_RGLOADER_LOAD);
    console.log("[+] Hook RGLoader_load @ " + loadAddr);
    Interceptor.attach(loadAddr, {
        onEnter: function (args) {
            callSeq++; inLoad = true; perCall = 0; liveAllocs.clear();
            const b64 = readRubyString(args[1]);
            console.log("\n[>>] rgloader_load #" + callSeq + (b64 ? " (b64 " + b64.length + " ký tự)" : ""));
            if (b64) saveInputB64(b64);
        },
        onLeave: function () {
            for (const [key, size] of liveAllocs) maybeDump(ptr(key), size, "live");
            liveAllocs.clear(); inLoad = false;
            console.log("[<<] #" + callSeq + " xong (đã dump " + dumpSeq + " AST).");
        }
    });
}

function scanAndHook() {
    let f = false;
    for (const mod of Process.enumerateModules()) if (/rgloader/i.test(mod.name)) { hookLoad(mod); f = true; }
    return f;
}

console.log("[*] rgloader dumper v4 — chỉ dump buffer AST plaintext. Output -> " + OUT_DIR);
if (!scanAndHook()) console.log("[*] Chờ rgloader nạp...");
try {
    Process.attachModuleObserver({ onAdded: function (m) { if (/rgloader/i.test(m.name)) { console.log("[+] rgloader nạp: " + m.name); hookLoad(m); } } });
} catch (e) { const t = setInterval(function () { if (scanAndHook()) clearInterval(t); }, 1000); }
console.log("[*] Sẵn sàng. Kích hoạt Curic Scale++ để nạp file .rb.");
