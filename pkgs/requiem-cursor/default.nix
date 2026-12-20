{
  lib,
  stdenvNoCC,
  win2xcur,
}:
stdenvNoCC.mkDerivation {
  pname = "requiem-cursor";
  version = "1.0";

  src = ./Requiem;

  nativeBuildInputs = [win2xcur];

  installPhase = ''
    runHook preInstall
    mkdir -p $out/share/icons/Requiem/cursors
    ${win2xcur}/bin/win2xcur \
      -o $out/share/icons/Requiem/cursors ./cursors/*.ani

    # Xcursor 按标准名查找（left_ptr/xterm/...），上游是 Windows 名
    # （Arrow/Hand/...），补标准名软链；未覆盖的 shape 回退到 default
    cd $out/share/icons/Requiem/cursors
    ln -sf Arrow left_ptr
    ln -sf Arrow default
    ln -sf Arrow right_ptr
    ln -sf AppStarting progress
    ln -sf Crosshair crosshair
    ln -sf Hand hand2
    ln -sf Hand link
    ln -sf Help help
    ln -sf Help question_arrow
    ln -sf IBeam xterm
    ln -sf IBeam text
    ln -sf Move move
    ln -sf No not-allowed
    ln -sf No forbidden
    ln -sf NWPen pencil
    ln -sf SizeAll fleur
    ln -sf SizeAll size_all
    ln -sf SizeNS sb_v_double_arrow
    ln -sf SizeNS ns-resize
    ln -sf SizeNS size_ver
    ln -sf SizeNWSE fd_double_arrow
    ln -sf SizeNWSE nwse-resize
    ln -sf SizeNWSE size_fdiag
    ln -sf SizeNESW bd_double_arrow
    ln -sf SizeNESW nesw-resize
    ln -sf SizeNESW size_bdiag
    ln -sf SizeWE sb_h_double_arrow
    ln -sf SizeWE ew-resize
    ln -sf SizeWE size_hor
    ln -sf UpArrow up_arrow
    ln -sf UpArrow up-arrow
    ln -sf Wait wait
    ln -sf Wait watch

    cat > $out/share/icons/Requiem/index.theme <<'XEOF'
[Icon Theme]
Name=Requiem
Comment=Requiem (安魂曲) cursor theme
Directories=cursors

[cursors]
Inherits=default
XEOF

    runHook postInstall
  '';

  meta = with lib; {
    description = "Requiem (安魂曲) cursor theme";
    license = licenses.unlicense;
    platforms = platforms.all;
  };
}
