# psp-gcc 4.0.4a

A GCC 4.0.4 cross compiler for the PSP (Allegrex), built for matching decompilation of games compiled with
Sony's GCC 4.0.4 based psp-gcc. It is:

- [GNU GCC 4.0.4](https://ftp.gnu.org/gnu/gcc/gcc-4.0.4/)
- plus the pspdev Allegrex patch ([ps2dev psptoolchain 65aaa94632](https://github.com/badboy/ps2dev-psptoolchain/blob/65aaa94632/gcc-4.0.2.patch)),
- plus the changes of the [LBP-PSP-Decomp](https://github.com/Jstar269/LBP-PSP-Decomp/tree/a8140a3/toolchain/gcc4)
  GCC 4.x build kit (its build 4.0.4c),
- plus the seven GCC diffs of [invizimals-decomp](https://github.com/YggdrasziI/invizimals-decomp/tree/5fdcbeb/tools/gcc)
  (build 4.0.4a; rationale in its [notes/COMPILER.md](https://github.com/YggdrasziI/invizimals-decomp/blob/5fdcbeb/notes/COMPILER.md)),
- plus `patches/allegrex-mult-cost-4.0.4.diff`: the Allegrex integer multiply cost is `COSTS_N_INSNS (5)`, as in
  Sony's compiler (from release v4.0.4b; the file names stay 4.0.4a).

Thanks to the authors of those projects; this repo packages their work.

## Release

`psp-gcc-4.0.4a.tar.xz` holds the driver and `cc1` for x86_64 Linux, C only, relocatable. It has no assembler.
Add the Sony binutils 2.14 assembler from decomp.me's
[psp-gcc-1.3.1](https://github.com/decompme/compilers/releases/download/compilers/psp-gcc-1.3.1.tar.gz)
(`psp/bin/as`, 32-bit, needs `libc6-i386`) as `libexec/gcc/psp/4.0.4/sony-as`, and next to it this `as`, which
drops the `-mno-pdr` option binutils 2.14 does not know:

```sh
#!/bin/sh
for a; do shift; [ "$a" = -mno-pdr ] || set -- "$@" "$a"; done
exec "$(dirname "$0")/sony-as" "$@"
```

## Building

```sh
PREFIX=$PWD/out SONY_AS=/abs/psp-gcc-1.3.1/psp/bin/as PSPDEV_BIN=/abs/pspdev/bin sh build.sh
sh package.sh out/psp-gcc-4.0.4a
```

Host requirements are listed in `lbp-gcc4-kit/README.md`. The release was built on Debian 13 (host GCC 14.2).

## License

GPL-3.0-or-later, see `LICENSE`. `lbp-gcc4-kit/` and `invizimals/` are unmodified copies of the commits linked
above and keep their own notices (GPL-3.0-or-later; `host-qsort-4.0.4.diff` also BSD-3-Clause).
`pspdev/65aaa94632-gcc-4.0.2.patch` and GCC itself are GPL-2.0-or-later. `build.sh`, `package.sh` and
`patches/` are Copyright (C) 2026 TGE.
