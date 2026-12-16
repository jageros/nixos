{ lib, pkgs, ... }:
let
  # npm 发行包已包含所有 JS 依赖，无需在首次运行时联网安装。
  aicommits = pkgs.stdenvNoCC.mkDerivation rec {
    pname = "aicommits";
    version = "5.0.1";
    src = pkgs.fetchurl {
      url = "https://registry.npmjs.org/aicommits/-/aicommits-${version}.tgz";
      hash = "sha256-vjG/2rT8B3oojQqw5igJmtGdR1+1aR4zSjHstv/kFps=";
    };
    nativeBuildInputs = [ pkgs.makeWrapper ];
    installPhase = ''
      mkdir -p "$out/lib/aicommits"
      cp -r dist package.json "$out/lib/aicommits/"
      makeWrapper ${lib.getExe pkgs.nodejs} "$out/bin/aicommits" \
        --add-flags "$out/lib/aicommits/dist/cli.mjs"
    '';
  };
  mkAiCommits = suffix: language: pkgs.writeShellScriptBin "aicommits-${suffix}" ''
    exec ${aicommits}/bin/aicommits -p "固定格式：:icon: type: message. 强制规则：1. :icon:：根据代码变更性质自动匹配标准 Emoji 短码（如 :sparkles: :bug: :memo: :art: :recycle: :zap: :white_check_mark: :rocket: :wrench: :rewind:）。2. type：必须为全小写英文，且严格根据代码内容从以下列表中单选最匹配的一项：feat, fix, docs, style, refactor, perf, test, build, ci, chore, revert. 3. message：精准概括本次变更的核心目的。使用祈使句，末尾无标点。内容语言固定为${language}. 4. 输出限制：仅输出符合上述格式的纯文本单行结果。严禁使用 Markdown 代码块、引号、前后缀、换行或任何分析解释。 示例：:sparkles: feat: add kuaishou campaign module, :bug: fix: prevent duplicate submission on weak network"
  '';
in {
  home.packages = [
    aicommits (mkAiCommits "en" "英文") (mkAiCommits "cn" "中文")
  ];
}
