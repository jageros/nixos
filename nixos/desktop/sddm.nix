{ config, lib, pkgs, ... }:
let
  westonArgs = lib.splitString " " config.services.displayManager.sddm.wayland.compositorCommand;
  cat = lib.getExe' pkgs.coreutils "cat";
  grep = lib.getExe' pkgs.gnugrep "grep";

  # The login compositor runs before Niri. Keep Weston's default input configuration.
  loginWeston = pkgs.writeShellScript "sddm-weston-dp" ''
    weston=( ${lib.escapeShellArgs westonArgs} )
    ini_index=$((''${#weston[@]} - 1))
    if [[ -z "''${XDG_RUNTIME_DIR:-}" || "$ini_index" -lt 2 || "''${weston[ini_index - 1]}" != -c ]]; then
      exec "''${weston[@]}" "$@"
    fi

    shopt -s nullglob
    connected_dp=()
    four_k_dp=()
    for connector in /sys/class/drm/card*-DP-*; do
      [[ -r "$connector/status" && -r "$connector/modes" ]] || continue
      read -r status < "$connector/status" && [[ "$status" == connected ]] || continue
      read -r mode < "$connector/modes" && [[ -n "$mode" ]] || continue
      connected_dp+=("$connector")
      if ${grep} -Fxq 3840x2160 "$connector/modes"; then
        four_k_dp+=("$connector")
      fi
    done

    if (( ''${#four_k_dp[@]} == 1 )); then
      primary=''${four_k_dp[0]}
    elif (( ''${#connected_dp[@]} == 1 )); then
      primary=''${connected_dp[0]}
    else
      exec "''${weston[@]}" "$@"
    fi

    connector=''${primary##*/}
    card=''${connector%%-*}
    primary_name=''${connector#*-}
    login_ini="$XDG_RUNTIME_DIR/sddm-weston.ini"
    if {
      ${cat} "''${weston[ini_index]}" &&
      for connector in /sys/class/drm/"$card"-*; do
        [[ -f "$connector/status" ]] || continue
        output=''${connector##*/}
        output=''${output#*-}
        [[ "$output" != "$primary_name" ]] || continue
        printf '\n[output]\nname=%s\nmode=off\n' "$output"
      done
    } > "$login_ini"; then
      weston[ini_index]="$login_ini"
      exec "''${weston[@]}" "--drm-device=$card" "$@"
    fi

    exec "''${weston[@]}" "$@"
  '';
in
{
  # qylock 只提供登录主题，进入 Niri 后由 Noctalia 管理锁屏。
  programs.qylock = {
    enable = true;
    theme = "forest";
    sddm.enable = true;
    quickshell.enable = false;
  };

  services.displayManager = {
    defaultSession = "niri";
    sddm = {
      enable = true;
      wayland = {
        enable = true;
        compositor = "weston";
      };
      settings.Wayland.CompositorCommand = toString loginWeston;
    };
  };
}
