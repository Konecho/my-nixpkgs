{
  lib,
  stdenvNoCC,
}:
stdenvNoCC.mkDerivation {
  pname = "requiem-cursor";
  version = "1.0";

  src = ./Requiem;

  installPhase = ''
    mkdir -p $out/share/icons/Requiem
    mv ./* $out/share/icons/Requiem
  '';

  meta = with lib; {
    description = "Requiem (安魂曲) cursor theme";
    license = licenses.unlicense;
    platforms = platforms.all;
  };
}
