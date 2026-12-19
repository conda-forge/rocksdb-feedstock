echo on

rem thirdparty.inc exports these paths to static consumers. Resolve them at import time.
rem this workaround can be removed if https://github.com/meta/rocksdb/pull/16102 is merged.
set "libdir=$<BUILD_INTERFACE:%LIBRARY_PREFIX:\=/%>$<INSTALL_INTERFACE:$<INSTALL_PREFIX>>/lib"
for %%C in (RELEASE DEBUG) do (
    set "GFLAGS_LIB_%%C=%libdir%/gflags.lib"
    set "SNAPPY_LIB_%%C=%libdir%/snappy.lib"
    set "ZLIB_LIB_%%C=%libdir%/zlib.lib"
    set "LZ4_LIB_%%C=%libdir%/lz4.lib"
    set "ZSTD_LIB_%%C=%libdir%/zstd.lib"
)

echo Running CMake...
cmake -GNinja ^
      -DROCKSDB_INSTALL_ON_WINDOWS=ON ^
      -DCMAKE_BUILD_TYPE=Release ^
      -DFAIL_ON_WARNINGS=ON ^
      -DPORTABLE=ON ^
      -DUSE_RTTI=ON ^
      -DWITH_BENCHMARK_TOOLS:BOOL=OFF ^
      -DWITH_GFLAGS=ON ^
      -DWITH_LZ4=ON ^
      -DWITH_SNAPPY=ON ^
      -DWITH_TESTS=OFF ^
      -DWITH_TOOLS=OFF ^
      -DWITH_ZLIB=ON ^
      -DWITH_ZSTD=ON ^
      -WITH_BZ2=ON ^
      -WITH_JEMALLOC=OFF ^
      -DCMAKE_INSTALL_PREFIX=%LIBRARY_PREFIX% ^
      -S src ^
      -B build
if errorlevel 1 exit 1

echo Running CMake build...
cmake --build build
if errorlevel 1 exit 1

echo Running CMake install...
cmake --install build
if errorlevel 1 exit 1

