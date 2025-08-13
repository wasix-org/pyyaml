#! /bin/bash

set -exuo pipefail

rm -rf build dist *.egg-info

source .cross-venv/bin/activate

DEPS_DIR=$(realpath ../python-wasix-binaries/)

export WASIXCC_WASM_EXCEPTIONS=yes
export WASIXCC_PIC=yes
export WASIXCC_COMPILER_FLAGS="\
  -I$DEPS_DIR/include/libyaml:\
  -L$DEPS_DIR/lib:\
  -lyaml"

python -m build --wheel .