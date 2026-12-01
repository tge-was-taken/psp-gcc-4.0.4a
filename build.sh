#!/bin/sh
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 TGE
# Build $PREFIX/psp-gcc-4.0.4a: the LBP kit's 4.0.4c, then the Invizimals diffs and patches/ on top.
#
#   PREFIX=/abs/out SONY_AS=/abs/psp-gcc-1.3.1/psp/bin/as PSPDEV_BIN=/abs/pspdev/bin sh build.sh
#
# SONY_AS is the assembler of decomp.me's psp-gcc-1.3.1 kit; PSPDEV_BIN holds pspdev's psp-ld and friends.
# WORK (default $PREFIX/work) holds downloads and work trees, about 2 GB. JOBS sets make -j.
set -eu
HERE=$(cd "$(dirname "$0")" && pwd)
: "${PREFIX:?}" "${SONY_AS:?}" "${PSPDEV_BIN:?}"
WORK=${WORK:-$PREFIX/work}
mkdir -p "$PREFIX" "$WORK/dl"
# fetch.sh downloads only what is missing from the download dir
cp -n "$HERE/pspdev/65aaa94632-gcc-4.0.2.patch" "$WORK/dl/"
sed "s|\$HOME/hst-gcc/psp-gcc-1.3.1/psp/bin/as|$SONY_AS|" "$HERE/lbp-gcc4-kit/sony-as" > "$PREFIX/sony-as"
chmod 755 "$PREFIX/sony-as"
export PSPDEV_BIN LBP_GCC4_ROOT="$PREFIX" LBP_GCC4_DL="$WORK/dl" LBP_GCC4_WORK="$WORK/work" \
  LBP_GCC4_AS="$PREFIX/sony-as"
sh "$HERE/lbp-gcc4-kit/build.sh" 4.0.4c
sh "$HERE/invizimals/build_404a.sh"
W=$WORK/work/psp-gcc-4.0.4a
(cd "$W/gcc-4.0.4" && patch -p1 -F0 --no-backup-if-mismatch < "$HERE/patches/allegrex-mult-cost-4.0.4.diff")
(cd "$W/build/gcc" && make -j"${JOBS:-2}" cc1 cc1plus MAKEINFO=true \
  CFLAGS="-O1 -g0 -std=gnu89 -fcommon -fpermissive -w -U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=0" > ../make-patches.log 2>&1) \
  || { tail -20 "$W/build/make-patches.log"; exit 1; }
cp "$W/build/gcc/cc1" "$W/build/gcc/cc1plus" "$PREFIX/psp-gcc-4.0.4a/libexec/gcc/psp/4.0.4/"
echo "BUILD_OK psp-gcc-4.0.4a + patches/"
