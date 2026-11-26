# --- Kmscon ---

{
  config,
  pkgs,
  lib,
  globals,
  ...
}:
{

  options.modules = {
    kmscon.enable = lib.mkOption {
      type = lib.types.bool;
      default = false;
      example = true;
      description = ''
        Enables Kmscon that replaces the kernel default virtual terminal.
      '';
    };
  };

  config = lib.mkIf config.modules.kmscon.enable {

    # Require fonts used.
    fonts.packages = [ pkgs.nerd-fonts.hack ];

    # A nicer terminal only interface if needed.
    services.kmscon = {
      enable = true;
      fonts = [
        {
          name = "Hack Nerd Font Mono";
          package = pkgs.nerd-fonts.hack;
        }
      ];
      hwRender = true;
      useXkbConfig = true;
      # Check if option even exists, as the modules is used standalone in the ISO.
      autologinUser = lib.mkIf (
        if config ? modules.boot.autoLogin then config.modules.boot.autoLogin else false
      ) globals.user;
      extraConfig = ''

        login=/bin/bash -i
        font-size=14

        palette=custom
        palette-red=172, 66, 66
        palette-light-red=172, 66, 66
        palette-green=144, 169, 89
        palette-light-green=144, 169, 89
        palette-yellow=24, 191, 117
        palette-light-yellow=24, 191, 117
        palette-blue=106, 159, 181
        palette-light-blue=106, 159, 181
        palette-magenta=170, 117, 159
        palette-light-magenta=170, 117, 159
        palette-cyan=117, 181, 170
        palette-light-cyan=117, 181, 170
        palette-black=20, 22, 27
        palette-background=20, 22, 27
        palette-dark-grey=100, 100, 100
        palette-white=242, 244, 243
        palette-foreground=242, 244, 243
        palette-light-grey= 200, 200, 200

      '';
    };

  };
}
