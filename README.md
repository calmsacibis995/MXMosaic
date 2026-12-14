# MXMosaic

![NCSA Mosaic icon](debian/icons/mosaic_128x128.png)

MXMosaic (Multimedia eXtended Mosaic) is a fork of NCSA Mosaic 2.7
developed at the [National Center for Supercomputing Applications (NCSA)](https://www.ncsa.illinois.edu/)
at the University of Illinois (1993–1997). This fork improves upon the original Mosaic by fixing bugs, and improving compatibility with modern systems, while maintaining its existing functionality and user interface. Packages for modern Debian/Ubuntu systems are also available.

This tree now includes a full 3-way merge of Mosaic-CK 2.7ck13
(`http://www.floodgap.com/retrotech/machten/mosaic/`, Cameron Kaiser) into
MXMosaic. Mosaic-CK is based on NCSA Mosaic 2.7b5; MXMosaic packaging and
2.7b9/macOS work are preserved. The application version string now reports
`2.7ck13` (from `src/MOSAIC_VERSION.h`).

### Mosaic-CK merge notes

- Default renderer: Mosaic-CK's alternative renderer is enabled by default.
- Classic renderer: available at runtime via **Options → Use Classic Renderer**
  (resource: `*classicRenderer`, default `False`).
- CK features retained in the merged source include UTF-8/Windows-1252 entity
  handling, alignment/`<notables>`/table/rendering improvements, progressive
  rendering, script/style handling, Gopher/news/security fixes, and saved
  preferences under `~/.mosaic/`.
- HTTPS support is enabled in the default build via `libwww2/HTTPScurl.c`
  (`-DDIRECT_HTTPS -DHAS_CURL`), which fetches `https://` URLs using an external
  `curl` command (requires `curl` in `PATH`; certificate verification is
  delegated to curl defaults). VMS Mosaic's native OpenSSL HTTPS path was
  evaluated but not ported because it depends on VMS Mosaic-specific HTTP/UI
  internals.
- CK/VMS-derived sources/assets imported include `libwww2/HTTPScurl.c/.h`,
  `libhtmlw/HTMLutf8.h`, `src/MOSAIC_VERSION.h`, and `src/bitmaps/gopher_url.xbm`.
- macOS build compatibility was restored after the merge by fixing
  clang/implicit-declaration issues in affected CK-imported modules while
  keeping CK behavior.

This tree now includes a full 3-way merge of Mosaic-CK 2.7ck13
(`http://www.floodgap.com/retrotech/machten/mosaic/`, Cameron Kaiser) into
MXMosaic. Mosaic-CK is based on NCSA Mosaic 2.7b5; MXMosaic packaging and
2.7b11/macOS work are preserved.

### Mosaic-CK merge notes

- Default renderer: Mosaic-CK's alternative renderer is enabled by default.
- Classic renderer: available at runtime via **Options → Use Classic Renderer**
  (resource: `*classicRenderer`, default `False`).
- CK features retained in the merged source include UTF-8/Windows-1252 entity
  handling, alignment/`<notables>`/table/rendering improvements, progressive
  rendering, script/style handling, Gopher/news/security fixes, and saved
  preferences under `~/.mosaic/`.
- HTTPS support is enabled in the default build via `libwww2/HTTPScurl.c`
  (`-DDIRECT_HTTPS -DHAS_CURL`), which fetches `https://` URLs using an external
  `curl` command (requires `curl` in `PATH`; certificate verification is
  delegated to curl defaults). VMS Mosaic's native OpenSSL HTTPS path was
  evaluated but not ported because it depends on VMS Mosaic-specific HTTP/UI
  internals.
- CK/VMS-derived sources/assets imported include `libwww2/HTTPScurl.c/.h`,
  `libhtmlw/HTMLutf8.h`, `src/MOSAIC_VERSION.h`, and `src/bitmaps/gopher_url.xbm`.
- macOS build compatibility was restored after the merge by fixing
  clang/implicit-declaration issues in affected CK-imported modules while
  keeping CK behavior.

Many thanks to [Sean MacLennan and Alan Wylie](https://web.archive.org/web/20120915154245/seanm.ca/mosaic/)
for the original porting work, and to Marc Andreessen, Eric Bina and the
rest of the NCSA team for kicking things off.

## Building from Source

### Platform

Debian 13 (trixie) or Ubuntu 22.04+. The build system requires GCC with
`-std=gnu89` support (all versions in Debian 10+ qualify).

### 1. Install build dependencies

```bash
sudo apt-get install \
  build-essential \
  libmotif-dev \
  libjpeg62-turbo-dev \
  libpng-dev \
  libxmu-headers \
  libxpm-dev \
  libxmu-dev
```

> **Note for older docs / tutorials:** `libpng12-dev` and `x11proto-print-dev`
> are no longer available in Debian 13+. Use `libpng-dev` (libpng16) instead.
> No source changes are required — the code is compatible.

### 2. Build the binary

```bash
make linux
```

This compiles all internal libraries (`libwww2`, `libXmx`, `libhtmlw`,
`libnut`) and links the final binary at `src/Mosaic`.

### 3. Run

```bash
src/Mosaic
```

To open a specific URL on launch:

```bash
src/Mosaic https://example.com
```

## Building an RPM (Fedora / RHEL)

The repository includes an RPM spec file at `ncsa-mosaic.spec` and convenience
Make targets.

### 1. Install build dependencies

```bash
sudo dnf install rpm-build gcc make motif-devel libjpeg-turbo-devel   libpng-devel libXmu-devel libXpm-devel libXt-devel libX11-devel   libXext-devel libICE-devel libSM-devel desktop-file-utils   libappstream-glib
```

### 2. Build the package

```bash
make rpm
```

This creates a source tarball and builds a binary RPM under
`dist/rpmbuild/RPMS/`. To build only a source RPM:

```bash
make srpm
```

### macOS (Darwin)

NCSA Mosaic is an X11/Motif application, so a macOS build needs an X server
and a Motif implementation. The `darwin` target uses clang (the system
compiler) together with Homebrew's OpenMotif and XQuartz.

#### 1. Install the dependencies

```bash
brew install openmotif libpng jpeg
brew install --cask xquartz    # if not already installed
```

XQuartz provides the X server and `libXpm`; Homebrew provides OpenMotif,
libpng and libjpeg under `$(brew --prefix)` (normally `/opt/homebrew` on
Apple silicon or `/usr/local` on Intel Macs).

#### 2. Build the binary

```bash
make darwin
```

This uses `makefiles/Makefile.darwin`. The Homebrew and XQuartz prefixes are
detected automatically, but can be overridden if you use a non-standard
layout:

```bash
make darwin BREW_PREFIX=/usr/local MOTIF_PREFIX=/usr/local/opt/openmotif
```

#### 3. Run

```bash
open -a XQuartz      # start the X server once
src/Mosaic
```

`DISPLAY` is normally set to `:0` by XQuartz. To open a specific URL:

```bash
src/Mosaic https://example.com
```

---

## Building the Debian Package

### Quick build

```bash
dpkg-buildpackage -b -uc
```

The resulting `.deb` is placed one directory above the source tree:

```
../ncsa-mosaic_2.7b11-1_amd64.deb
```

### Install build dependencies via mk-build-deps (recommended)

```bash
sudo apt-get install devscripts equivs
sudo mk-build-deps --install --remove debian/control
```

### Install the package

```bash
sudo dpkg -i ../ncsa-mosaic_2.7b11-1_amd64.deb
sudo apt-get install -f   # resolve any missing runtime deps
ncsa-mosaic
```

The package installs:

| Path | Content |
|------|---------|
| `/usr/bin/ncsa-mosaic` | Main executable |
| `/etc/X11/app-defaults/Mosaic` | X application resources |
| `/etc/mosaic/mosaic-spoof-agents` | Browser spoof agent list |
| `/etc/mosaic/mosaic-user-defs` | User-facing defaults |
| `/usr/share/applications/edu.illinois.ncsa.mosaic.desktop` | Desktop entry |
| `/usr/share/metainfo/edu.illinois.ncsa.mosaic.metainfo.xml` | AppStream metadata |
| `/usr/share/icons/hicolor/<size>/apps/edu.illinois.ncsa.mosaic.png` | Icons (16–512 px) |

---

## What Was Changed for Modern Toolchains

The upstream source predates ANSI C. The build has since been updated for
modern toolchains on both Linux and macOS; the actual source cleanup was
limited to removing dead declarations and fixing mismatched format strings,
prototypes and casts — no functional behaviour was changed.

### Linux / Debian 13 (`makefiles/Makefile.linux`)

1. **`-std=gnu89` added to `CFLAGS`** — GCC 14 rejects implicit function
   declarations and implicit `int` return types by default; `gnu89` restores
   the permissive K&R behaviour without touching any source files.
2. **X11 include/library paths updated** — `/usr/X11R6/include` →
   `/usr/include`; `-L/usr/X11R6/lib` removed (standard paths suffice on
   modern Debian).

### macOS / Darwin (`makefiles/Makefile.darwin`)

The new target builds with clang and `-std=gnu17`, using
`-DMOTIF1_2 -DAPPLE -Dunix` to select the existing POSIX/Apple code paths.
K&R function definitions are kept and the corresponding compiler warnings
(`-Wno-deprecated-non-prototype` for clang, `-Wno-old-style-definition` for
GCC) are suppressed rather than rewriting hundreds of definitions. A full
`make darwin` from a clean tree now completes with **no warnings and no
errors**.

Source-level fixes made for the warning-clean build include:

- `malloc.h` → `stdlib.h` on Apple platforms;
- missing `#include`s and function prototypes;
- unused variables/declarations/functions removed;
- `(int)client_data` casts corrected for 64-bit pointer-to-integer
  conversions;
- `%ld`/`%lx` format strings for `time_t`, `off_t` and pointer values;
- the `gifread.c` stack-overflow check corrected to compare pointers
  instead of ints;
- `xpmread.c` table initialisers changed to proper struct initialisers.

---

## CI / Jenkins

Automated builds run on
[jenkins.proxy.spojenet.cz](https://jenkins.proxy.spojenet.cz/job/Building/job/MXMosaic/)
for amd64, armhf and aarch64 across Debian buster → forky and Ubuntu
focal → resolute, driven by `debian/Jenkinsfile`.

---

## Licence

NCSA Mosaic is Copyright © 1993–1997 Board of Trustees of the University
of Illinois. Non-commercial use is free of charge. See `COPYRIGHT` for
the full terms.
      src/Mosaic

### Windows (Cygwin)

NCSA Mosaic is an X11/Motif application. On Windows, the supported build path is via Cygwin with an X server (e.g. Cygwin/X).

* Install Cygwin (x86_64) and these packages (via the Cygwin setup program): `gcc-core`, `make`, `libXm-devel` (OpenMotif/Motif), `libX11-devel`, `libXt-devel`, `libXmu-devel`, `libXext-devel`, `libXpm-devel`, `libpng-devel`, `libjpeg-devel`, `zlib-devel`, and `libnsl-devel`.

* From a Cygwin shell, build with:

      make cygwin

* Start an X server (e.g. `startxwin`) and run:

      src/Mosaic.exe
