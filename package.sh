#!/bin/sh
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 TGE
# Pack the C compiler of an install into OUT_DIR/psp-gcc-4.0.4a.tar.xz (driver, cc1, COPYING, README).
#
#   sh package.sh PREFIX/psp-gcc-4.0.4a [OUT_DIR]
set -eu
HERE=$(cd "$(dirname "$0")" && pwd)
SRC=$1
OUT=$(cd "${2:-.}" && pwd)
NAME=psp-gcc-4.0.4a
STAGE=$(mktemp -d)
trap 'rm -rf "$STAGE"' EXIT
D=$STAGE/$NAME
mkdir -p "$D/bin" "$D/libexec/gcc/psp/4.0.4"
cp "$SRC/bin/psp-gcc" "$D/bin/"
cp "$SRC/libexec/gcc/psp/4.0.4/cc1" "$D/libexec/gcc/psp/4.0.4/"
cp "$HERE/LICENSE" "$D/COPYING"
cat > "$D/README" <<'TXT'
psp-gcc 4.0.4a: GCC 4.0.4 for the PSP with the pspdev patch, the LBP-PSP-Decomp 4.0.4c changes, the
invizimals-decomp diffs and the Allegrex multiply cost of Sony's compiler. C only, compile only (-c or -S).
No assembler: put the Sony binutils 2.14 as (decomp.me psp-gcc-1.3.1, psp/bin/as) in libexec/gcc/psp/4.0.4/
behind a wrapper that drops -mno-pdr.
Source, build recipe and licence: https://github.com/tge-was-taken/psp-gcc-4.0.4a (GPL, see COPYING).
TXT
chmod -R u=rwX,go=rX "$D"
cd "$STAGE"
tar --sort=name --owner=0 --group=0 --numeric-owner --mtime=2026-11-28 -cf - "$NAME" | xz -9e > "$OUT/$NAME.tar.xz"
