#!/bin/sh
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 TGE
# Build $PREFIX/psp-gcc-4.0.4a: the LBP kit's 4.0.4c, then the Invizimals diffs on top.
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
