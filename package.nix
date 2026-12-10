{ lib, appimageTools, fetchurl, makeDesktopItem }:
let
  pname = "fieldcraft";
  version = "0.10.1";
  src = fetchurl {
    url = "https://github.com/tangency-labs/fieldcraft/releases/download/v${version}/fieldcraft-${version}-linux-x86_64.AppImage";
    hash = "sha256-KAo7VujVD62Gz6RdemIkQ4aHuWjMaOsKaJD/BUi5WqI=";
  };
  contents = appimageTools.extractType2 { inherit pname version src; };
  desktopItem = makeDesktopItem {
    name = pname;
    desktopName = "FieldCraft";
    comment = "Finite element analysis";
    exec = "fieldcraft %f";
    icon = pname;
    categories = [ "Graphics" "Engineering" ];
    terminal = false;
  };
in
appimageTools.wrapType2 {
  inherit pname version src;
  extraInstallCommands = ''
    install -Dm444 ${desktopItem}/share/applications/${pname}.desktop $out/share/applications/${pname}.desktop
    install -Dm444 ${contents}/.DirIcon $out/share/icons/hicolor/256x256/apps/${pname}.png
  '';
  meta = {
    description = "FieldCraft finite element analysis desktop application";
    homepage = "https://github.com/tangency-labs/fieldcraft";
    changelog = "https://github.com/tangency-labs/fieldcraft/releases/tag/v${version}";
    license = with lib.licenses; [ mit asl20 ];
    platforms = [ "x86_64-linux" ];
    mainProgram = pname;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
  };
}
