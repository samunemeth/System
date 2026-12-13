# --- Configuration for Joseph ---

{
  config,
  pkgs,
  lib,
  globals,
  ...
}:
{

  # High-level modularised configuration.
  modules = {

    # System options.
    system = {
      isDesktop = false;
      hibernation = true;
      powerTuning = true;
      fprint = true;
      autoMountDrives = true;
    };

    # Boot options.
    boot = {
      silentBoot = true;
      luksPrompt = true;
      autoLogin = true;
      secureboot = true; # Turn off before first boot!
      latestKernel = true;
    };

    # Locale options.
    locale = {
      timeZone = "Europe/Amsterdam";
      keyboardLayouts = [ "us" ];
      grammar = false;
    };

    # Key remapping.
    keyd = {
      enable = true;
      remapPageKeys = true;
      unmapBackspace = false;
    };

    # YubiKey options.
    yubikey = {
      enable = true;
      login = false;
      sudo = false;
      ssh = false;
    };

    # File options.
    seafile = {
      enable = true;
      repos = {
        "c408d948-519a-434e-b0eb-25ed48521d06" = "Documents";
        "87301c95-5ca7-4789-a6ba-861870cbc5cc" = "Notes";
      };
    };
    copyparty.enable = true;

    # GUIs to install and use.
    qtile = {
      enable = true;
    };
    kmscon = {
      enable = true;
      specialisation = false;
    };

    # General package options.
    packages = {
      lowPriority = true;
      manuals = true;
    };

    # Apps to install.
    apps = {
      alacritty = true;
      dmenu = true;
      eduvpn = false;
      epy = false;
      firefox = true;
      ipycalc = true;
      lf = true;
      mpv = true;
      neovim = true;
      thunderbird = true;
      tmux = true;
      vscode = false;
      zathura = true;
    };

    # Programming languages to install.
    code = {
      bash = true;
      c = true;
      haskell = true;
      java = true;
      julia = false;
      latex = true;
      lua = true;
      nix = true;
      python = true;
      rust = true;
      tlaplus = false;
    };

  };

  # Only enable integrated graphics, as it suffices for most tasks, and has
  # greatly reduced power usage.
  hardware.graphics.enable = true;
  services.xserver.videoDrivers = [ "amdgpu" ];

}
