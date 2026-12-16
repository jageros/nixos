{ pkgs, ... }:
let
  localFonts = pkgs.runCommand "jager-local-fonts" {
    nativeBuildInputs = [ pkgs.unzip ];
  } ''
    mkdir -p "$out/share/fonts/opentype"
    unzip -jq ${../../assets/fonts/coco.zip} 'Comic Code/*.otf' -d "$out/share/fonts/opentype"
    install -Dm444 ${../../assets/fonts/NaiLanYunDuoShengYeYe-2.ttf} \
      "$out/share/fonts/truetype/NaiLanYunDuoShengYeYe-2.ttf"
  '';
  defaults = [ "Comic Code" "AaNLYDSYY (Non-Commercial Use)" ];
in {
  fonts = {
    packages = with pkgs; [
      localFonts
      noto-fonts
      noto-fonts-color-emoji
      noto-fonts-cjk-sans
      nerd-fonts.monaspace
      material-symbols
      comic-mono
      ubuntu-sans
      ubuntu-sans-mono
      nerd-fonts.ubuntu-sans
    ];

    enableDefaultPackages = false;
    fontconfig.defaultFonts = {
      monospace = defaults;
      sansSerif = defaults;
      serif = defaults;
    };
  };
}
