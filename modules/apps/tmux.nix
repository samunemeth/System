# --- Tmux ---

{
  config,
  pkgs,
  lib,
  globals,
  ...
}:
let

  tmux-package = pkgs.tmux;

  tmux-config-file = pkgs.writers.writeText "tmux-config-file" ''

    # Colors.
    set -g status-bg black
    set -g status-fg white

    # Correct terminal colors.
    set -g default-terminal "tmux-256color"
    set -ag terminal-overrides ",*:RGB"

    # Status bar.
    set -g status-interval 5
    set -g status-right '| 󰃠 #(xbacklight -get)%% | 󰂎 #(cat /sys/class/power_supply/BAT0/capacity)%% #(awk "{printf \"%.0f\", \$1/1000000}" /sys/class/power_supply/BAT0/power_now)W | %Y-%m-%d %H:%M '

    # Small tweaks.
    set -g status-keys emacs
    set -s escape-time 0
    set -g history-limit 50000
    set -g display-time 4000

    # Set prefix
    unbind C-b
    set -g prefix C-Space
    bind C-Space send-prefix

    # Movement between panes.
    bind h select-pane -L
    bind l select-pane -R
    bind k select-pane -U
    bind j select-pane -D

  '';

  wrapped-tmux = pkgs.symlinkJoin {
    name = "wrapped-tmux";
    buildInputs = [ pkgs.makeWrapper ];
    paths = [ tmux-package ];
    postBuild = ''
      wrapProgram $out/bin/tmux \
        --add-flags "\
          -f ${tmux-config-file} \
        "
    '';
  };

in
{

  options.modules = {
    apps.tmux = lib.mkOption {
      type = lib.types.bool;
      default = true;
      example = false;
      description = ''
        Enables Tmux.
      '';
    };
  };

  config =
    lib.mkAlwaysThenIf config.modules.apps.tmux
      {
        modules.export-apps.tmux = wrapped-tmux;
      }
      {

        environment.systemPackages = [ wrapped-tmux ];

      };

}
