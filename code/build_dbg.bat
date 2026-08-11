@echo off
call "C:\Program Files\Microsoft Visual Studio\18\Community\VC\Auxiliary\Build\vcvars64.bat" >nul
cd /d E:\D\code
cl /nologo /std:c++17 /EHsc /O2 /I include /Fe:ruby_decompile_dbg.exe apps\ruby_decompile_dbg.cpp src\ast\node_decoder.cpp src\ast\value_decoder.cpp src\ast\node_schema.cpp src\ast\ruby_source.cpp src\format\decode.cpp src\io\mstream.cpp >build_dbg.log 2>&1
