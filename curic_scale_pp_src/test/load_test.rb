# frozen_string_literal: true

# Load Curic Scale++ end to end under the shim and report what got wired up.
# Exits non-zero on any load-time error.

require_relative "su_shim"

ROOT = File.expand_path("..", __dir__)

def section(title)
  puts "\n--- #{title} ---"
end

begin
  require File.join(ROOT, "curic_scale_pp.rb")
rescue Exception => e
  warn "FAIL registering extension: #{e.class}: #{e.message}"
  warn e.backtrace.first(12).join("\n")
  exit 1
end

ex = $SU_CALLS[:register_extension].first
unless ex
  warn "FAIL: no extension registered"
  exit 1
end

section "extension"
puts "name        : #{ex.name}"
puts "version     : #{ex.version}"
puts "creator     : #{ex.creator}"
puts "copyright   : #{ex.copyright}"
puts "loader path : #{ex.path}"

begin
  ex.load_extension
rescue Exception => e
  warn "FAIL loading plugin: #{e.class}: #{e.message}"
  warn e.backtrace.reject { |l| l.include?("su_shim") }.first(15).join("\n")
  exit 1
end

section "loaded ruby files"
loaded = $LOADED_FEATURES.select { |f| f.include?("curic_scale_pp") }
loaded.each { |f| puts "  #{f.sub(ROOT.tr('\\', '/') + '/', '')}" }
puts "count: #{loaded.size}"

section "constants under CURIC::ScalePlusPlus"
mods = CURIC::ScalePlusPlus.constants.sort
puts mods.join(", ")

section "UI wired up"
puts "commands   : #{$SU_CALLS[:command].inspect}"
puts "toolbars   : #{$SU_CALLS[:toolbar].inspect}"
puts "menu items : #{$SU_CALLS[:menu_item].inspect}"
puts "timers     : #{$SU_TIMERS.map { |t| t[:sec] }.inspect}"
puts "messagebox : #{$SU_CALLS[:messagebox].inspect}"

section "key entry points respond?"
checks = {
  "PLUGIN.toggle"            => CURIC::ScalePlusPlus.respond_to?(:toggle),
  "PLUGIN.build_commands"    => CURIC::ScalePlusPlus.respond_to?(:build_commands),
  "PLUGIN.set_behavior"      => CURIC::ScalePlusPlus.respond_to?(:set_behavior),
  "PLUGIN.active_overlay"    => CURIC::ScalePlusPlus.respond_to?(:active_overlay),
  "PLUGIN.create_menu"       => CURIC::ScalePlusPlus.respond_to?(:create_menu),
  "PLUGIN.observer set"      => !CURIC::ScalePlusPlus.observer.nil?,
  "PLUGIN.settings set"      => !CURIC::ScalePlusPlus.settings.nil?,
  "ScalePP2Overlay defined"  => CURIC::ScalePlusPlus.const_defined?(:ScalePP2Overlay),
  "ScalePPTool defined"      => CURIC::ScalePlusPlus.const_defined?(:ScalePPTool),
  "DimsUI.show_dialog"       => CURIC::ScalePlusPlus::DimsUI.respond_to?(:show_dialog),
  "Licensing.register_license" => CURIC::ScalePlusPlus::Licensing.respond_to?(:register_license),
  "LicenseUI.show"           => CURIC::ScalePlusPlus::LicenseUI.respond_to?(:show),
  "Update.check"             => CURIC::ScalePlusPlus::Update.respond_to?(:check),
  "RadialMenu module"        => CURIC::ScalePlusPlus.const_defined?(:RadialMenu),
}

fails = 0
checks.each do |label, ok|
  puts format("  %-28s %s", label, ok ? "OK" : "MISSING")
  fails += 1 unless ok
end

section "resource files referenced by the loaded code"
res = [
  "curic_scale_pp/Resources/icon.svg",
  "curic_scale_pp/Resources/icon.pdf",
  "curic_scale_pp/Resources/reset.png",
  "curic_scale_pp/Resources/icon_xyz.png",
  "curic_scale_pp/Resources/icon_x.png",
  "curic_scale_pp/Resources/icon_y.png",
  "curic_scale_pp/Resources/icon_z.png",
  "curic_scale_pp/Resources/show_dim.png",
  "curic_scale_pp/radial_menu/Resources/missing.png",
  "curic_scale_pp/radial_menu/Resources/text_command.png",
  "curic_scale_pp/radial_menu/Resources/tb_unknown.png",
  "curic_scale_pp/ui/html/dims.html",
  "curic_scale_pp/ui/js/dims.js",
  "curic_scale_pp/ui/css/dims.css",
  "curic_scale_pp/SF Pro Rounded_Bold.json",
]
res.each do |r|
  ok = File.exist?(File.join(ROOT, r))
  puts format("  %-52s %s", r, ok ? "OK" : "MISSING")
  fails += 1 unless ok
end

section "result"
if fails.zero?
  puts "PASS — plugin loads clean, all entry points and resources present"
  exit 0
else
  puts "FAIL — #{fails} problem(s)"
  exit 1
end
