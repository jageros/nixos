{ config, lib, ... }: {
  programs.git = {
    enable = true;
	lfs.enable = true;
    ignores = [
      ".cache/"
      ".DS_Store"
      ".idea/"
      "*.swp"
      "*.elc"
      "auto-save-list"
      ".direnv/"
      "node_modules"
      "result"
      "result-*"
    ];
	settings = {
		user = { name = config.var.git.username; }
		  // lib.optionalAttrs (config.var.git ? email) { email = config.var.git.email; };
		init.defaultBranch = "main";
		push.autoSetupRemote = true;
		pull.rebase = true;
		core.whitespace = "error";
		core.preloadindex = true;
		diff.context = "3";
		diff.interHunkContext = "10";
		# color.ui = "1";
		status = {
			branch = true;
			showStash = true;
			showUntrackedFiles = "all";
		};
		delta = {
			enable = true;
			options = {
				diff-so-fancy = true;
				line-numbers = true;
				true-color = "always";
				# features => named groups of settings, used to keep related settings organized
				# features = "";
			};
		};
		alias = {
		  essa = "push --force";
		  co = "checkout";
		  fuck = "commit --amend -m";
		  c = "commit -m";
		  ca = "commit -am";
		  forgor = "commit --amend --no-edit";
		  graph = "log --all --decorate --graph --oneline";
		  oops = "checkout --";
		  l = "log";
		  r = "rebase";
		  s = "status --short";
		  ss = "status";
		  d = "diff";
		  ps = "!git push origin $(git rev-parse --abbrev-ref HEAD)";
		  pl = "!git pull origin $(git rev-parse --abbrev-ref HEAD)";
		  af = "!git ls-files -moz --exclude-standard --deduplicate | fzf --multi --read0 --print0 | xargs -0 -r git --literal-pathspecs add --";
		  st = "status";
		  br = "branch";
		  df = "!git log --all --format='%H %h %cr [%cn] %s%d' | fzf --with-nth=2.. | cut -d' ' -f1 | xargs -r git show --first-parent --format=";
		  hist = ''
			log --pretty=format:"%Cgreen%h %Creset%cd %Cblue[%cn] %Creset%s%C(yellow)%d%C(reset)" --graph --date=relative --decorate --all'';
		  llog = ''
			log --graph --name-status --pretty=format:"%C(red)%h %C(reset)(%cd) %C(green)%an %Creset%s %C(yellow)%d%Creset" --date=relative'';
		  edit-unmerged = "!git diff --name-only --diff-filter=U -z | xargs -0 -r -o nvim --";
		};
	};
  };
}
