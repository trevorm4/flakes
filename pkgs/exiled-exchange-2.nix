{
  lib,
  appimageTools,
  fetchurl,
}:

let
  pname = "exiled-exchange-2";
  version = "0.16.3";

  src = fetchurl {
    url = "https://github.com/Kvan7/Exiled-Exchange-2/releases/download/v${version}/Exiled-Exchange-2-${version}.AppImage";
    hash = "sha256-aAHFELdlL7cccpzAW9ROHF1hZDAnQGTLLtDonS0CT2Q=";
  };

  appimageContents = appimageTools.extract { inherit pname version src; };
in
appimageTools.wrapType2 {
  inherit pname version src;

  extraInstallCommands = ''
    install -Dm444 "${appimageContents}/exiled-exchange-2.desktop" \
      "$out/share/applications/exiled-exchange-2.desktop"

    substituteInPlace "$out/share/applications/exiled-exchange-2.desktop" \
      --replace-fail 'Exec=AppRun' 'Exec=exiled-exchange-2'

    mkdir -p "$out/share"
    cp -a "${appimageContents}/usr/share/icons" "$out/share/"
  '';

  meta = {
    description = "Path of Exile 2 trading app for price checking";
    homepage = "https://github.com/Kvan7/Exiled-Exchange-2";
    changelog = "https://github.com/Kvan7/Exiled-Exchange-2/releases/tag/v${version}";
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    license = lib.licenses.mit;
    platforms = [ "x86_64-linux" ];
    mainProgram = "exiled-exchange-2";
  };
}
