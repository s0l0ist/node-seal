#!/usr/bin/env bash

cd ./submodules/emsdk/
source ./emsdk_env.sh > /dev/null

cd ../SEAL/

# Run CMake's generated JavaScript probes as CommonJS, despite the root package's module type.
mkdir -p build
printf '%s\n' '{"type":"commonjs"}' > build/package.json

FLAGS="-DNDEBUG -O3 -flto -fwasm-exceptions -msimd128"

exec emcmake cmake -S . -B build \
  -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_CXX_FLAGS_RELEASE="$FLAGS" \
  -DCMAKE_C_FLAGS_RELEASE="$FLAGS" \
  -DSEAL_USE_INTRIN=ON \
  -DSEAL_USE_MSGSL=OFF \
  -DSEAL_BUILD_BENCH="${BUILD_BENCH:-OFF}" \
  -DSEAL_THROW_ON_TRANSPARENT_CIPHERTEXT="${THROW_ON_TRANSPARENT:-ON}"
