{
  lib,
  theme,
  ...
}: {
  programs.fzf = {
    enable = true;
    enableFishIntegration = true;

    defaultCommand = "fd --type f --strip-cwd-prefix --hidden --follow --exclude .git";
    fileWidget.command = "fd --type f --strip-cwd-prefix --hidden --follow --exclude .git";

    colors = {
      "bg+" = theme.colors.bg_visual;
      bg = "-1";
      border = theme.colors.border_highlight;
      fg = theme.colors.fg;
      "fg+" = theme.colors.fg;
      gutter = "-1";
      header = theme.colors.orange;
      hl = theme.colors.purple;
      "hl+" = theme.colors.purple;
      info = theme.colors.dark3;
      marker = theme.colors.accent;
      pointer = theme.colors.accent;
      prompt = theme.colors.accent;
      query = theme.colors.fg;
      scrollbar = theme.colors.border_highlight;
      "selected-bg" = theme.colors.bg_visual;
      separator = theme.colors.orange;
      spinner = theme.colors.accent;
    };

    defaultOptions = [
      "--ansi"
      "--border=none"
      "--highlight-line"
      "--info=inline-right"
      "--layout=reverse"
      "--prompt=❯ "
      "--pointer=❯"
      "--height=40%"
    ];

    fileWidget.options = [
      "--preview=${lib.escapeShellArg "bat --color=always --line-range=:500 {}"}"
    ];
  };
}
