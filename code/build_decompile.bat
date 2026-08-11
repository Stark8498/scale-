@echo off
call "C:\Program Files\Microsoft Visual Studio\18\Community\VC\Auxiliary\Build\vcvars64.bat"
cd /d E:\D\code
cl /nologo /std:c++17 /EHsc /O2 /I include /Fe:ruby_decompile.exe ^
  apps\ruby_decompile.cpp ^
  src\ast\node_decoder.cpp ^
  src\ast\value_decoder.cpp ^
  src\ast\node_schema.cpp ^
  src\ast\ruby_source.cpp ^
  src\format\decode.cpp ^
  src\io\mstream.cpp
