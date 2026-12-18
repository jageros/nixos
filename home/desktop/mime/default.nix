{
  xdg.configFile."mimeapps.list".force = true;

  xdg.mimeApps = {
    enable = true;
    defaultApplications = {
      "text/markdown" = "nvim-kitty.desktop";
      "text/plain" = "nvim-kitty.desktop";
      "text/x-shellscript" = "nvim-kitty.desktop";
      "text/x-python" = "nvim-kitty.desktop";
      "text/x-go" = "nvim-kitty.desktop";
      "text/css" = "nvim-kitty.desktop";
      "text/javascript" = "nvim-kitty.desktop";
      "text/x-c" = "nvim-kitty.desktop";
      "text/x-c++" = "nvim-kitty.desktop";
      "text/x-java" = "nvim-kitty.desktop";
      "text/x-rust" = "nvim-kitty.desktop";
      "text/x-yaml" = "nvim-kitty.desktop";
      "text/x-toml" = "nvim-kitty.desktop";
      "text/x-dockerfile" = "nvim-kitty.desktop";
      "text/x-xml" = "nvim-kitty.desktop";
      "text/x-php" = "nvim-kitty.desktop";
      # 显式关联 qimgv 未声明的 SVG 和 TIFF 类型。
      "image/jpeg" = "qimgv.desktop";
      "image/jpg" = "qimgv.desktop";
      "image/png" = "qimgv.desktop";
      "image/svg+xml" = "qimgv.desktop";
      "image/bmp" = "qimgv.desktop";
      "image/tiff" = "qimgv.desktop";
      "image/webp" = "zen-beta.desktop";
      "image/gif" = "zen-beta.desktop";
      "x-scheme-handler/http" = "google-chrome.desktop";
      "x-scheme-handler/https" = "google-chrome.desktop";
      "text/html" = "google-chrome.desktop";
      # PDF 需使用 Zathura 的 MuPDF 桌面入口。
      "application/pdf" = "org.pwmt.zathura-pdf-mupdf.desktop";
      "x-scheme-handler/chrome" = "zen-beta.desktop";
      "application/x-extension-htm" = "google-chrome.desktop";
      "application/x-extension-html" = "google-chrome.desktop";
      "application/x-extension-shtml" = "google-chrome.desktop";
      "application/xhtml+xml" = "google-chrome.desktop";
      "application/x-extension-xhtml" = "google-chrome.desktop";
      "application/x-extension-xht" = "google-chrome.desktop";
      "inode/directory" = "loaf.desktop";
      "application/x-directory" = "loaf.desktop";
    };
  };

  # 为 xdg-open 提供可直接启动 Kitty 和 Neovim 的桌面入口。
  xdg.desktopEntries."nvim-kitty" = {
    name = "Nvim (kitty)";
    exec = "kitty -e nvim %F";
    terminal = false;
    type = "Application";
    categories = [ "Utility" "TextEditor" ];
    mimeType = [ "text/plain" ];
  };
}
