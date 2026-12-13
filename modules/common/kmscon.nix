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
    kmscon.specialisation = lib.mkOption {
      type = lib.types.bool;
      default = false;
      example = true;
      description = ''
        Enables a specialisation that boots into Kmscon without Qtile running.
      '';
    };
  };

  config = lib.mkIf config.modules.kmscon.enable {

    specialisation = lib.mkIf config.modules.kmscon.specialisation {
      kmscon.configuration = {
        system.nixos.tags = [ "kmscon" ];
        modules.qtile.enable = lib.mkForce false;
        services.xserver.enable = lib.mkForce false;
        services.xserver.displayManager.lightdm.enable = lib.mkForce false;
      };
    };

    # TODO: Move this to a better place.
    # Rules for no sudo password while changing monitor brightness.
    security.sudo.extraRules = lib.mkAfter [
      {
        commands = [
          {
            command = "/run/current-system/sw/bin/xbacklight";
            options = [ "NOPASSWD" ];
          }
        ];
        groups = [ "wheel" ];
      }
    ];

    # Require fonts used.
    fonts.packages = [ pkgs.nerd-fonts.hack ];

    # A nicer terminal only interface if needed.
    services.kmscon = {
      enable = true;
      useXkbConfig = true;
      config = {
        login = "/bin/bash -i";
        mouse = false;

        # Disable hardware acceleration as it reduces the quality of the font.
        hwaccel = false;
        font-engine = "freetype";
        font-name = "Hack Nerd Font Mono";
        font-size = 16;

        grab-scroll-up = "<Logo>y+k";
        grab-scroll-down = "<Logo>e+j";
        grab-page-up = "<Logo>b+u";
        grab-page-down = "<Logo>f+d";
        grab-zoom-in = "<Logo>i";
        grab-zoom-out = "<Logo>o";
        grab-rotate-cw = "<Logo>r";
        grab-rotate-ccw = "<Logo>t";

        palette = "custom";
        palette-red = "172,66,66";
        palette-light-red = "172,66,66";
        palette-green = "144,169,89";
        palette-light-green = "144,169,89";
        palette-yellow = "24,191,117";
        palette-light-yellow = "24,191,117";
        palette-blue = "106,159,181";
        palette-light-blue = "106,159,181";
        palette-magenta = "170,117,159";
        palette-light-magenta = "170,117,159";
        palette-cyan = "117,181,170";
        palette-light-cyan = "117,181,170";
        palette-black = "20,22,27";
        palette-background = "20,22,27";
        palette-dark-grey = "100,100,100";
        palette-white = "242,244,243";
        palette-foreground = "242,244,243";
        palette-light-grey = "200,200,200";
      };
    };

  };
}
