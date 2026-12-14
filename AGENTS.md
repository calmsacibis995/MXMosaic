# AGENTS.md - Working AI Reference for MXMosaic

## Project Overview
**Type**: Debian Package (legacy C application)
**Purpose**: NCSA Mosaic 2.7b6, merged with Mosaic-CK 2.7ck13, with extensions — one of the first
graphical web browsers (1993–1997)
**Status**: Active packaging, upstream archived
**Repository**: git@github.com:calmsacibis995/MXMosaic.git
**AppStream ID**: `edu.illinois.ncsa.mosaic`
**Debian package**: `ncsa-mosaic` version `2.7b11-1`
**Jenkins pipeline**: https://jenkins.proxy.spojenet.cz/job/Building/job/MXMosaic/

## Key Technologies
- C (K&R / gnu89/gnu17-compatible legacy code) — NCSA/Mosaic-CK source
- Motif (libXm) GUI toolkit
- Debian packaging (debhelper compat 13)
- AppStream metainfo

## Architecture & Structure
```
MXMosaic/
├── src/              # Main Mosaic binary source (includes Mosaic-CK features, MOSAIC_VERSION.h)
├── libXmx/           # Motif helper library
├── libhtmlw/         # HTML widget library (CK UTF-8/rendering changes)
├── libwww2/          # HTTP/FTP/Gopher/network library (includes HTTPScurl.c/.h, not wired by default)
├── libnut/           # Utility library
├── libdtm/           # DTM (unused in standard build)
├── libnet/           # DTM network layer (unused)
├── makefiles/
│   ├── Makefile.linux  # Linux build config (patched for Debian 13)
│   └── Makefile.darwin # macOS build config (clang + Homebrew Motif + XQuartz)
├── debian/           # Debian packaging (ncsa-mosaic 2.7b11-1)
└── AGENTS.md
```

## Build Dependencies (Debian 13 / trixie)
```
build-essential, libmotif-dev, libjpeg62-turbo-dev, libpng-dev,
libxmu-headers, libxpm-dev, libxmu-dev
```
Note: `libpng12-dev` and `x11proto-print-dev` are obsolete — use `libpng-dev`.

## Development Workflow

### Build locally
```bash
dpkg-buildpackage -b -uc
```

### Build on macOS
```bash
brew install openmotif libpng jpeg
make darwin        # clean build: 0 warnings, 0 errors with clang
src/Mosaic
```

### Install build deps
```bash
sudo apt-get install build-essential libmotif-dev libjpeg62-turbo-dev \
  libpng-dev libxmu-headers libxpm-dev libxmu-dev
```

### Run the browser
```bash
src/Mosaic        # after make linux
ncsa-mosaic       # after dpkg install
```

## Key Patches Applied for Modern Toolchains
- `makefiles/Makefile.linux`: `-std=gnu89` added to CFLAGS (GCC 14 rejects
  implicit function declarations by default); X include path changed from
  `/usr/X11R6/include` → `/usr/include`; removed stale `-L/usr/X11R6/lib`;
  `-DDIRECT_HTTPS -DHAS_CURL` enables the `HTTPScurl` https handler.
- `makefiles/Makefile.darwin`: macOS target uses clang, `-std=gnu17`,
  `-DMOTIF1_2 -DAPPLE -Dunix`, Homebrew OpenMotif + XQuartz paths,
  `-Wno-deprecated-non-prototype`, and `-DDIRECT_HTTPS -DHAS_CURL` for HTTPS.
- Post-merge macOS/clang compatibility fixes were applied to CK-imported modules (missing prototypes/includes, K&R/implicit-int declarations, include-guard collisions, obsolete `sys_errlist` declarations, and modern-libpng compatibility via the existing MXMosaic `readPNG.c`) while preserving MXMosaic makefiles/packaging and CK behavior.
- Source cleanup for warning-free builds: `malloc.h` → `stdlib.h` on Apple,
  missing includes/prototypes, unused declarations/functions removed,
  64-bit-safe `(int)(long)client_data` casts, `%ld`/`%lx` format strings,
  gifread stack-overflow pointer comparison, and struct initialisers in
  `xpmread.c`. Pre-merge macOS builds were warning-clean; the CK import reintroduced legacy warnings in imported modules, but `make clean && make darwin` completes without errors on macOS/clang.

## AppStream / Desktop Integration
- Metainfo: `debian/edu.illinois.ncsa.mosaic.metainfo.xml`
  - Validates clean with `appstreamcli validate --pedantic --no-net`
- Desktop entry: `debian/edu.illinois.ncsa.mosaic.desktop`
- Icons: hicolor PNG at 16, 24, 32, 48, 64, 128, 256, 512 px
  - Source: https://github.com/alrra/browser-logos/tree/a94987f/src/archive/mosaic
  - Installed as `edu.illinois.ncsa.mosaic.png` in each hicolor size dir

## CI / Jenkins
- Folder: `Building`, job: `MXMosaic`
- URL: https://jenkins.proxy.spojenet.cz/job/Building/job/MXMosaic/
- Branch: `debianized`
- Jenkinsfile: `debian/Jenkinsfile`
- Builds for architectures detected from `debian/control` (Architecture: any
  → amd64, armhf, aarch64) across multiple Debian/Ubuntu distributions.

## Troubleshooting
- **Compile errors about implicit declarations**: ensure `-std=gnu89` is in
  `makefiles/Makefile.linux` CFLAGS — this code predates ANSI C.
- **Missing X11R6 paths**: update `xinc` and `xlibs` in `Makefile.linux`;
  modern Debian puts X headers/libs in standard system paths.
- **libpng API errors**: `png_set_message_fn` / `png_get_msg_ptr` were removed
  in libpng 1.4; the call is already inside `#ifdef SAM_NO` so it won't
  compile — do not remove that guard.
- **macOS: `malloc.h` not found**: use `<stdlib.h>` under `__APPLE__` (Apple
  has no `malloc.h`).
- **macOS: Motif/X11 not found**: install `openmotif` and XQuartz, or pass
  `BREW_PREFIX=` / `MOTIF_PREFIX=` / `X11_PREFIX=` to `make darwin`.
- **macOS: `unix` macro undefined**: the darwin target passes `-Dunix` because
  clang does not define the bare `unix` macro.
