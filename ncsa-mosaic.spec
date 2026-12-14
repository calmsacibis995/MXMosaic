%global debug_package %{nil}

Name:           ncsa-mosaic
Version:        2.7b11
Release:        1%{?dist}
Summary:        One of the first graphical web browsers (NCSA Mosaic)

License:        NCSA
URL:            https://github.com/calmsacibis995/MXMosaic
Source0:        %{name}-%{version}.tar.gz

BuildRequires:  gcc
BuildRequires:  make
BuildRequires:  motif-devel
BuildRequires:  libjpeg-turbo-devel
BuildRequires:  libpng-devel
BuildRequires:  libXmu-devel
BuildRequires:  libXpm-devel
BuildRequires:  libXt-devel
BuildRequires:  libX11-devel
BuildRequires:  libXext-devel
BuildRequires:  libICE-devel
BuildRequires:  libSM-devel
BuildRequires:  desktop-file-utils
BuildRequires:  libappstream-glib

Requires:       xorg-x11-fonts-misc

%description
NCSA Mosaic 2.7 is one of the first graphical web browsers, originally
developed at the National Center for Supercomputing Applications (NCSA)
at the University of Illinois. It played a pivotal role in popularising
the World Wide Web by introducing inline images and a point-and-click
interface to navigate hypertext documents.

This package provides MXMosaic, a maintained fork with bug fixes and
compatibility improvements for modern systems, including a full merge of
Mosaic-CK 2.7ck13 features.

%prep
%setup -q

%build
%make_build linux

%install
install -D -m 0755 src/Mosaic %{buildroot}%{_bindir}/ncsa-mosaic
install -D -m 0644 Mosaic.ad %{buildroot}%{_sysconfdir}/X11/app-defaults/Mosaic
install -D -m 0644 mosaic-spoof-agents %{buildroot}%{_sysconfdir}/mosaic/mosaic-spoof-agents
install -D -m 0644 mosaic-user-defs %{buildroot}%{_sysconfdir}/mosaic/mosaic-user-defs
install -D -m 0644 debian/edu.illinois.ncsa.mosaic.desktop %{buildroot}%{_datadir}/applications/edu.illinois.ncsa.mosaic.desktop
install -D -m 0644 debian/edu.illinois.ncsa.mosaic.metainfo.xml %{buildroot}%{_datadir}/metainfo/edu.illinois.ncsa.mosaic.metainfo.xml
for sz in 16 24 32 48 64 128 256 512; do
  install -D -m 0644 debian/icons/mosaic_${sz}x${sz}.png \
    %{buildroot}%{_datadir}/icons/hicolor/${sz}x${sz}/apps/edu.illinois.ncsa.mosaic.png
done

%check
desktop-file-validate %{buildroot}%{_datadir}/applications/edu.illinois.ncsa.mosaic.desktop || :
appstream-util validate-relax --nonet %{buildroot}%{_datadir}/metainfo/edu.illinois.ncsa.mosaic.metainfo.xml || :

%files
%license COPYRIGHT
%doc README.md CHANGES FEATURES
%{_bindir}/ncsa-mosaic
%config(noreplace) %{_sysconfdir}/X11/app-defaults/Mosaic
%dir %{_sysconfdir}/mosaic
%config(noreplace) %{_sysconfdir}/mosaic/mosaic-spoof-agents
%config(noreplace) %{_sysconfdir}/mosaic/mosaic-user-defs
%{_datadir}/applications/edu.illinois.ncsa.mosaic.desktop
%{_datadir}/metainfo/edu.illinois.ncsa.mosaic.metainfo.xml
%{_datadir}/icons/hicolor/*/apps/edu.illinois.ncsa.mosaic.png

%changelog
* Mon Dec 14 2026 Stefanos Stefanidis <www.fe32gr23@gmail.com> - 2.7b11-1
- Initial RPM packaging for Fedora/RHEL
* Sat Apr 12 2025 Vítězslav Dvořák <info@vitexsoftware.cz> - 2.7b9-1
- Build with make linux using system Motif/libpng/libjpeg
- Install desktop entry, AppStream metainfo, and hicolor icons
