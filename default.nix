{
  stdenv,
  fetchurl,
  autoPatchelfHook,
  binwalk,
  makeWrapper,
  wrapQtAppsHook,
  e2fsprogs,
  gst_all_1,
  pulseaudio-qt,
  qtwebengine,
  ...
}:

stdenv.mkDerivation {
  pname = "designer3";
  version = "1.0.0";

  src = fetchurl {
    url = "https://download.fotobuch.de/designer3-setups/Designer3_linux64_installer.run";
    hash = "sha256-SWKez369vXXHkZekkjyF9hDIis4UYpvQ6Iv6No+DfrI=";
  };

  nativeBuildInputs = [
    autoPatchelfHook
    binwalk
    makeWrapper
    wrapQtAppsHook
  ];

  autoPatchelfIgnoreMissingDeps = [ "libQt6WaylandEglClientHwIntegration.so.6" ];

  buildInputs = [
    e2fsprogs
    gst_all_1.gstreamer
    gst_all_1.gst-plugins-base
    pulseaudio-qt
    qtwebengine
  ];

  unpackCmd = "binwalk --extract --include=7zip --directory=. $src";

  dontBuild = true;

  installPhase = ''
    mkdir -p $out/bin $out/lib
    cp -R */* $out/lib

    makeWrapper $out/lib/Designer3 $out/bin/designer3 \
      --set LD_LIBRARY_PATH $out/lib \
  '';
}
