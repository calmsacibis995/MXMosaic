##
## Toplevel Makefile for all Makefiles
##

##
## Scott Powers
##

# Ensure a POSIX shell is used (avoids Windows SHELL paths with spaces, e.g. on Cygwin).
SHELL := /bin/sh
export SHELL

all: dev_$(DEV_ARCH)

list: dev_
help: dev_
dev_::
	@echo "You must specify one of the following or set the environment variable"
	@echo "[DEV_ARCH] to one of the following:"
	@echo "  freebsd -- x86 running freebsd DYNAMIC"
	@echo "  freebsd-static -- x86 running freebsd ALL STATIC"
	@echo "  freebsd-static-motif -- x86 running freebsd STATIC MOTIF"
	@echo "  netbsd -- x86 running netbsd DYNAMIC"
	@echo "  netbsd-static -- x86 running netbsd ALL STATIC"
	@echo "  netbsd-static-motif -- x86 running netbsd STATIC MOTIF"
	@echo "  linux -- x86 running Linux 1.2.13 DYNAMIC"
	@echo "  linux-static -- x86 running Linux 1.2.13 ALL STATIC"
	@echo "  linux-static-motif -- x86 running Linux 1.2.13 STATIC MOTIF"
	@echo "  darwin -- macOS (XQuartz + Homebrew Motif) DYNAMIC"
	@echo "  unicos -- Cray PVP running UNICOS (tested with 10.0 and MOTIF)"
	@echo "  cygwin -- x86/x86_64 running Cygwin (Windows, X11/Motif)"
	@echo "  cygwin-static-motif -- Cygwin with static Motif"
	@echo " "
	@echo "To make a Purify or Quantify version of Mosaic, put a 'p_' or"
	@echo "  'q_' in front of the platform."
	@echo "If your OS is not listed, you will need to copy one of the"
	@echo "  the Makefiles.OS in the 'makefiles' directory, edit it for"
	@echo "  your system, edit this Makefile to add your system, compile,"
	@echo "  and send in your changes to: mosaic-x@ncsa.uiuc.edu."

purifyd:
	$(MAKE) p_$(DEV_ARCH)

quantifyd:
	$(MAKE) q_$(DEV_ARCH)

rm_and_touch:
	@rm -f config.h
	@touch config.h

dev_freebsd: rm_and_touch freebsd
freebsd: rm_and_touch
	"$(MAKE)" -f makefiles/Makefile.freebsd DEV_ARCH=freebsd
p_freebsd: rm_and_touch
	"$(MAKE)" -f makefiles/Makefile.freebsd purifyd DEV_ARCH=freebsd
q_freebsd: rm_and_touch
	"$(MAKE)" -f makefiles/Makefile.freebsd quantifyd DEV_ARCH=freebsd

dev_freebsd_static: rm_and_touch freebsd_static
freebsd_static: rm_and_touch
	"$(MAKE)" -f makefiles/Makefile.freebsd staticd DEV_ARCH=freebsd
p_freebsd_static: rm_and_touch
	"$(MAKE)" -f makefiles/Makefile.freebsd p_staticd DEV_ARCH=freebsd
q_freebsd_static: rm_and_touch
	"$(MAKE)" -f makefiles/Makefile.freebsd q_staticd DEV_ARCH=freebsd

dev_freebsd_static_motif: rm_and_touch freebsd_static_motif
freebsd_static_motif: rm_and_touch
	"$(MAKE)" -f makefiles/Makefile.freebsd static_motifd DEV_ARCH=freebsd
p_freebsd_static_motif: rm_and_touch
	"$(MAKE)" -f makefiles/Makefile.freebsd p_static_motifd DEV_ARCH=freebsd
q_freebsd_static_motif: rm_and_touch
	"$(MAKE)" -f makefiles/Makefile.freebsd q_static_motifd DEV_ARCH=freebsd

dev_netbsd: rm_and_touch netbsd
netbsd: rm_and_touch
	"$(MAKE)" -f makefiles/Makefile.netbsd DEV_ARCH=netbsd
p_netbsd: rm_and_touch
	"$(MAKE)" -f makefiles/Makefile.netbsd purifyd DEV_ARCH=netbsd
q_netbsd: rm_and_touch
	"$(MAKE)" -f makefiles/Makefile.netbsd quantifyd DEV_ARCH=netbsd

dev_netbsd_static: rm_and_touch netbsd_static
netbsd_static: rm_and_touch
	"$(MAKE)" -f makefiles/Makefile.netbsd staticd DEV_ARCH=netbsd
p_netbsd_static: rm_and_touch
	"$(MAKE)" -f makefiles/Makefile.netbsd p_staticd DEV_ARCH=netbsd
q_netbsd_static: rm_and_touch
	"$(MAKE)" -f makefiles/Makefile.netbsd q_staticd DEV_ARCH=netbsd

dev_netbsd_static_motif: rm_and_touch netbsd_static_motif
netbsd_static_motif: rm_and_touch
	"$(MAKE)" -f makefiles/Makefile.netbsd static_motifd DEV_ARCH=netbsd
p_netbsd_static_motif: rm_and_touch
	"$(MAKE)" -f makefiles/Makefile.netbsd p_static_motifd DEV_ARCH=netbsd
q_netbsd_static_motif: rm_and_touch
	"$(MAKE)" -f makefiles/Makefile.netbsd q_static_motifd DEV_ARCH=netbsd

dev_linux: rm_and_touch linux
linux: rm_and_touch
	"$(MAKE)" -f makefiles/Makefile.linux DEV_ARCH=linux
p_linux: rm_and_touch
	"$(MAKE)" -f makefiles/Makefile.linux purifyd DEV_ARCH=linux
q_linux: rm_and_touch
	"$(MAKE)" -f makefiles/Makefile.linux quantifyd DEV_ARCH=linux

dev_linux_static: rm_and_touch linux_static
linux_static: rm_and_touch
	"$(MAKE)" -f makefiles/Makefile.linux staticd DEV_ARCH=linux
p_linux_static: rm_and_touch
	"$(MAKE)" -f makefiles/Makefile.linux p_staticd DEV_ARCH=linux
q_linux_static: rm_and_touch
	"$(MAKE)" -f makefiles/Makefile.linux q_staticd DEV_ARCH=linux

dev_linux_static_motif: rm_and_touch linux_static_motif
linux_static_motif: rm_and_touch
	"$(MAKE)" -f makefiles/Makefile.linux static_motifd DEV_ARCH=linux
p_linux_static_motif: rm_and_touch
	"$(MAKE)" -f makefiles/Makefile.linux p_static_motifd DEV_ARCH=linux
q_linux_static_motif: rm_and_touch
	"$(MAKE)" -f makefiles/Makefile.linux q_static_motifd DEV_ARCH=linux

dev_darwin: rm_and_touch darwin
darwin: rm_and_touch
	"$(MAKE)" -f makefiles/Makefile.darwin DEV_ARCH=darwin
p_darwin: rm_and_touch
	"$(MAKE)" -f makefiles/Makefile.darwin purifyd DEV_ARCH=darwin
q_darwin: rm_and_touch
	"$(MAKE)" -f makefiles/Makefile.darwin quantifyd DEV_ARCH=darwin

dev_unicos: rm_and_touch unicos
unicos: rm_and_touch
	"$(MAKE)" -f makefiles/Makefile.unicos static_motifd DEV_ARCH=unicos
p_unicos: rm_and_touch
	"$(MAKE)" -f makefiles/Makefile.unicos p_static_motifd DEV_ARCH=unicos
q_unicos: rm_and_touch
	"$(MAKE)" -f makefiles/Makefile.unicos q_static_motifd DEV_ARCH=unicos

dev_cygwin: rm_and_touch cygwin
cygwin: rm_and_touch
	"$(MAKE)" -f makefiles/Makefile.cygwin DEV_ARCH=cygwin
p_cygwin: rm_and_touch
	"$(MAKE)" -f makefiles/Makefile.cygwin purifyd DEV_ARCH=cygwin
q_cygwin: rm_and_touch
	"$(MAKE)" -f makefiles/Makefile.cygwin quantifyd DEV_ARCH=cygwin

dev_cygwin_static_motif: rm_and_touch cygwin_static_motif
cygwin_static_motif: rm_and_touch
	"$(MAKE)" -f makefiles/Makefile.cygwin static_motifd DEV_ARCH=cygwin
p_cygwin_static_motif: rm_and_touch
	"$(MAKE)" -f makefiles/Makefile.cygwin p_static_motifd DEV_ARCH=cygwin
q_cygwin_static_motif: rm_and_touch
	"$(MAKE)" -f makefiles/Makefile.cygwin q_static_motifd DEV_ARCH=cygwin

clean:
	cd libXmx; $(MAKE) clean
	cd libdtm; $(MAKE) clean
	cd libhtmlw; $(MAKE) clean
	cd libnet; $(MAKE) clean
	cd libnut; $(MAKE) clean
	cd libwww2; $(MAKE) clean
	cd src; $(MAKE) clean MOSAIC="Mosaic"
	@echo "Done cleaning..."

rpm:
	mkdir -p dist/rpmbuild/BUILD dist/rpmbuild/RPMS dist/rpmbuild/SOURCES dist/rpmbuild/SPECS dist/rpmbuild/SRPMS
	rm -rf dist/rpmbuild/SOURCES/ncsa-mosaic-2.7b11
	mkdir -p dist/rpmbuild/SOURCES/ncsa-mosaic-2.7b11
	tar --exclude='./dist' --exclude='./.git' --exclude='./debian/ncsa-mosaic' -cf - . | (cd dist/rpmbuild/SOURCES/ncsa-mosaic-2.7b11 && tar xf -)
	tar -C dist/rpmbuild/SOURCES -czf dist/rpmbuild/SOURCES/ncsa-mosaic-2.7b11.tar.gz ncsa-mosaic-2.7b11
	rpmbuild -bb ncsa-mosaic.spec \
		--define "_topdir $(CURDIR)/dist/rpmbuild"
	@echo "RPM(s) written to dist/rpmbuild/RPMS/"

srpm:
	mkdir -p dist/rpmbuild/BUILD dist/rpmbuild/RPMS dist/rpmbuild/SOURCES dist/rpmbuild/SPECS dist/rpmbuild/SRPMS
	rm -rf dist/rpmbuild/SOURCES/ncsa-mosaic-2.7b11
	mkdir -p dist/rpmbuild/SOURCES/ncsa-mosaic-2.7b11
	tar --exclude='./dist' --exclude='./.git' --exclude='./debian/ncsa-mosaic' -cf - . | (cd dist/rpmbuild/SOURCES/ncsa-mosaic-2.7b11 && tar xf -)
	tar -C dist/rpmbuild/SOURCES -czf dist/rpmbuild/SOURCES/ncsa-mosaic-2.7b11.tar.gz ncsa-mosaic-2.7b11
	rpmbuild -bs ncsa-mosaic.spec \
		--define "_topdir $(CURDIR)/dist/rpmbuild"
	@echo "SRPM written to dist/rpmbuild/SRPMS/"

