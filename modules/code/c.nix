# --- C ---

{
  config,
  pkgs,
  lib,
  globals,
  ...
}:
{

  options.modules = {
    code.c = lib.mkOption {
      type = lib.types.bool;
      default = false;
      example = true;
      description = ''
        Enables support for C.
        Includes LSP server and formatter.
      '';
    };
  };

  config = lib.mkIf config.modules.code.c {

    environment.systemPackages = with pkgs; [

      gcc
      libclang

    ];

  };
}
