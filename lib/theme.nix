{name ? "heliotrope-haze"}: let
  rawHexValue = color: builtins.substring 1 6 color;
  withAlpha = alpha: color: "${color}${alpha}";
  transparency = {
    color = "#00000000";
    terminalOpacity = 0.65;
    subtle = "30";
    selection = "55";
    muted = "aa";
  };

  themes = {
    "tokyo-night-storm" = {
      name = "tokyonight_storm";
      ghosttyTheme = "Tokyonight Storm";
      transparent = "#00000000";

      colors = {
        accent = "#7dcfff";
        bg = "#24283b";
        bg_dark = "#1f2335";
        bg_dark1 = "#1b1e2d";
        bg_float = "#1f2335";
        bg_highlight = "#292e42";
        bg_popup = "#1f2335";
        bg_search = "#3d59a1";
        bg_sidebar = "#1f2335";
        bg_statusline = "#1f2335";
        bg_visual = "#2e3c64";
        black = "#1d202f";
        blue = "#7aa2f7";
        blue0 = "#3d59a1";
        blue1 = "#2ac3de";
        blue2 = "#0db9d7";
        blue5 = "#89ddff";
        blue6 = "#b4f9f8";
        blue7 = "#394b70";
        border = "#1d202f";
        border_highlight = "#29a4bd";
        comment = "#565f89";
        cyan = "#7dcfff";
        dark3 = "#545c7e";
        dark5 = "#737aa2";
        diff_add = "#20303b";
        diff_change = "#252e49";
        diff_delete = "#37222c";
        error = "#db4b4b";
        fg = "#c0caf5";
        fg_dark = "#a9b1d6";
        fg_float = "#c0caf5";
        fg_gutter = "#3b4261";
        fg_sidebar = "#a9b1d6";
        red = "#f7768e";
        red1 = "#db4b4b";
        orange = "#ff9e64";
        yellow = "#e0af68";
        green = "#9ece6a";
        green1 = "#73daca";
        green2 = "#41a6b5";
        hint = "#1abc9c";
        info = "#0db9d7";
        magenta = "#bb9af7";
        magenta2 = "#ff007c";
        none = "NONE";
        purple = "#9d7cd8";
        teal = "#1abc9c";
        terminal_black = "#414868";
        todo = "#7aa2f7";
        warning = "#e0af68";
      };
    };

    "spiderverse" = {
      name = "spiderverse";
      transparent = "#00000000";

      colors = {
        accent = "#18d8f0";
        bg = "#07060e";
        bg_dark = "#050409";
        bg_dark1 = "#030308";
        bg_float = "#16092f";
        bg_highlight = "#28176a";
        bg_popup = "#1d1148";
        bg_search = "#4526b8";
        bg_sidebar = "#080612";
        bg_statusline = "#050409";
        bg_visual = "#6a39dc";
        black = "#05030a";
        blue = "#3060f0";
        blue0 = "#1a2872";
        blue1 = "#18d8f0";
        blue2 = "#11c8ff";
        blue5 = "#97edff";
        blue6 = "#d6fbff";
        blue7 = "#1e2d80";
        border = "#29155f";
        border_highlight = "#18d8f0";
        comment = "#7a72a8";
        cyan = "#18d8f0";
        dark3 = "#655d92";
        dark5 = "#a198ce";
        diff_add = "#122e18";
        diff_change = "#2a235a";
        diff_delete = "#4a1830";
        error = "#ff4b87";
        fg = "#f1ebff";
        fg_dark = "#d0c7f4";
        fg_float = "#fbf7ff";
        fg_gutter = "#3b3168";
        fg_sidebar = "#ddd5fb";
        red = "#ff4b87";
        red1 = "#ff1f6d";
        orange = "#ff6820";
        yellow = "#ffe066";
        green = "#40e055";
        green1 = "#80f095";
        green2 = "#2ab040";
        hint = "#40e055";
        info = "#18d8f0";
        magenta = "#ff38c8";
        magenta2 = "#ff00a8";
        none = "NONE";
        purple = "#8840f0";
        teal = "#10c8d8";
        terminal_black = "#342d62";
        todo = "#8840f0";
        warning = "#ffe066";
      };
    };

    # Rex's built-in "Heliotrope Haze" (Rex Beta.app themes.json): ANSI colors, semantic UI
    # colors (canvas, surfaces, strokes, containers), and its 256-color palette for extra shades.
    "heliotrope-haze" = {
      name = "heliotrope_haze";
      transparent = "#00000000";

      colors = {
        accent = "#ff7edb"; # accent
        bg = "#14101f"; # canvas
        bg_dark = "#14101f"; # canvas
        bg_dark1 = "#14101f"; # canvas
        bg_float = "#1b1725"; # surfaceSubtle
        bg_highlight = "#24202f"; # surfaceRaised
        bg_popup = "#24202f"; # surfaceRaised
        bg_search = "#342039"; # accentContainer
        bg_sidebar = "#1b1725"; # surfaceSubtle
        bg_statusline = "#1b1725"; # surfaceSubtle
        bg_visual = "#3a2b5c"; # terminalSelection
        black = "#211a33"; # ansi 0
        blue = "#7a9bf5"; # ansi 4
        blue0 = "#3b426b"; # palette 18
        blue1 = "#97b2f8"; # ansi 12
        blue2 = "#5fd0e5"; # ansi 6
        blue5 = "#82e0ef"; # ansi 14
        blue6 = "#c7d2ed"; # palette 195
        blue7 = "#272943"; # palette 17
        border = "#353042"; # strokeSubtle
        border_highlight = "#ff7edb"; # accentBorder
        comment = "#6f687f"; # contentTertiary
        cyan = "#5fd0e5"; # ansi 6
        dark3 = "#4a4458"; # stroke
        dark5 = "#8d859d"; # contentSecondary
        diff_add = "#232c33"; # successContainer
        diff_change = "#23233c"; # infoContainer
        diff_delete = "#331e30"; # dangerContainer
        error = "#f66e93"; # danger
        fg = "#dcd2ee"; # content
        fg_dark = "#b6abd0"; # ansi 7
        fg_float = "#f0eaf9"; # ansi 15
        fg_gutter = "#4a4458"; # stroke
        fg_sidebar = "#b6abd0"; # ansi 7
        red = "#f66e93"; # ansi 1
        red1 = "#fa8cab"; # ansi 9
        orange = "#f9917c"; # palette 208
        yellow = "#fdca6a"; # ansi 3
        yellow1 = "#fed98c"; # ansi 11
        green = "#72e0aa"; # ansi 2
        green1 = "#92edc0"; # ansi 10
        green2 = "#65b489"; # palette 40
        hint = "#5fd0e5"; # ansi 6
        info = "#7a9bf5"; # info
        magenta = "#c980f2"; # ansi 5
        magenta2 = "#da76c9"; # palette 199
        none = "NONE";
        purple = "#da9ff6"; # ansi 13
        teal = "#82e0ef"; # ansi 14
        terminal_black = "#6a5f85"; # ansi 8
        todo = "#7a9bf5"; # info
        warning = "#fdca6a"; # warning
      };
    };
  };
in
  if builtins.hasAttr name themes
  then themes.${name} // {inherit rawHexValue transparency withAlpha;}
  else throw "Unknown theme '${name}'. Available themes: ${builtins.concatStringsSep ", " (builtins.attrNames themes)}"
