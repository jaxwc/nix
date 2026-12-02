{
  lib,
  pkgs,
  ...
}: let
  json = pkgs.formats.json {};

  statusLine = pkgs.writeText "statusline.jq" ''
    def k: if . >= 1000 then "\(. / 1000 | round)k" else tostring end;

    [
      (.context_window.current_usage // empty
        | ((.input_tokens // 0) + (.cache_creation_input_tokens // 0)) as $new
        | "\($new + (.cache_read_input_tokens // 0) | k) ctx", "\($new | k) new"),
      (.rate_limits // empty
        | "\(.five_hour.used_percentage // 0 | round)–\(.seven_day.used_percentage // 0 | round)% usage")
    ]
    | join(" · ")
  '';

  settings = json.generate "claude-settings.json" {
    model = "opus";
    theme = "dark";
    cleanupPeriodDays = 120;
    agentPushNotifEnabled = true;
    promptSuggestionEnabled = false;
    awaySummaryEnabled = false;
    includeGitInstructions = false;

    attribution = {
      commit = "";
      pr = "";
      sessionUrl = false;
    };

    env.CLAUDE_CODE_SUPPRESS_SESSION_ATTRIBUTION = "1";

    statusLine = {
      type = "command";
      command = "${lib.getExe pkgs.jq} -rf ${statusLine}";
    };

    hooks.SessionStart = [
      {
        hooks = [
          {
            type = "command";
            command = "/bin/sh -c 'rex __internal session-start --agent claude --feature-session-naming=false 2>/dev/null || true'";
            timeout = 5;
          }
        ];
      }
    ];
  };
in {
  home.activation.claudeCode = lib.hm.dag.entryAfter ["writeBoundary"] ''
    run install -Dm644 ${settings} "$HOME/.claude/settings.json"
  '';
}
