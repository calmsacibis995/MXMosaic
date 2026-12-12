NCSA Mosaic
===========

![GitHub viewed with Mosaic](http://github.com/downloads/alandipert/ncsa-mosaic/github.png "GitHub with Mosaic")

This is NCSA Mosaic 2.7, one of the first graphical web browsers.
If you're on Ubuntu or something like it, your time machine is fueled
up and ready to go.  Follow the instructions below to build and run.

Many thanks to [Sean MacLennan and Alan Wylie](https://web.archive.org/web/20120915154245/seanm.ca/mosaic/) for doing the heavy lifting.  And, of course, hats off to Marc Andreessen, Eric Bina, and the rest of the [NCSA](http://www.ncsa.illinois.edu/) team for kicking things off for us.  Thanks!

Building
--------

### Linux (Ubuntu/Debian)

* First, install these packages:

      sudo apt-get install build-essential libmotif-dev libjpeg62-dev libpng12-dev x11proto-print-dev libxmu-headers libxpm-dev libxmu-dev

* Next, build with:

      make linux

* Run!

      src/Mosaic

### Windows (Cygwin)

NCSA Mosaic is an X11/Motif application. On Windows, the supported build path is via Cygwin with an X server (e.g. Cygwin/X).

* Install Cygwin (x86_64) and these packages (via the Cygwin setup program): `gcc-core`, `make`, `libXm-devel` (OpenMotif/Motif), `libX11-devel`, `libXt-devel`, `libXmu-devel`, `libXext-devel`, `libXpm-devel`, `libpng-devel`, `libjpeg-devel`, `zlib-devel`, and `libnsl-devel`.

* From a Cygwin shell, build with:

      make cygwin

* Start an X server (e.g. `startxwin`) and run:

      src/Mosaic.exe
