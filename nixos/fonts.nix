{ pkgs, ... }:
let
  localFonts = pkgs.runCommand "jager-local-fonts" {
    nativeBuildInputs = [ pkgs.unzip ];
  } ''
    mkdir -p "$out/share/fonts/opentype"
    unzip -jq ${../home/sources/fonts/coco.zip} 'Comic Code/*.otf' -d "$out/share/fonts/opentype"
    install -Dm444 ${../home/sources/fonts/NaiLanYunDuoShengYeYe-2.ttf} \
      "$out/share/fonts/truetype/NaiLanYunDuoShengYeYe-2.ttf"
  '';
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

    fontconfig = {
		# Monaspace Radon NF
      defaultFonts = {
		monospace = [ "Comic Code" "AaNLYDSYY (Non-Commercial Use)" ];
        sansSerif = [ "Comic Code" "AaNLYDSYY (Non-Commercial Use)" ] ;
        serif = [ "Comic Code" "AaNLYDSYY (Non-Commercial Use)" ];
        # emoji = [ "Noto Color Emoji" ];
      };
    };
  };
}
