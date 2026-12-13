# --- Rust ---

{
  config,
  pkgs,
  lib,
  globals,
  ...
}:
{

  options.modules = {
    code.rust = lib.mkOption {
      type = lib.types.bool;
      default = false;
      example = true;
      description = ''
        Enables support for Rust.
        Includes LSP server, formatter, Neovim plugin,
        and Cargo for package management.
      '';
    };
  };

  config = lib.mkIf config.modules.code.rust {

    environment.systemPackages = with pkgs; [

      cargo # Package manager.
      rustfmt # Formatter.
      rust-analyzer # LSP server.
      rustc # Analytics for Rust.

    ];

  };
}
