# --- Configuration for Edmund ---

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
      isDesktop = true;
      hibernation = true;
      powerTuning = false;
      fprint = false;
      autoMountDrives = true;
    };

    # Boot options.
    boot = {
      silentBoot = false;
      luksPrompt = true;
      autoLogin = true;
      secureboot = false; # Turn off before first boot!
      latestKernel = false;
    };

    # Locale options.
    locale = {
      timeZone = "Europe/Amsterdam";
      keyboardLayouts = [
        "us"
        "hu"
      ];
      grammar = false;
    };

    # Key remapping.
    keyd = {
      enable = true;
      remapPageKeys = false;
      unmapBackspace = false;
    };

    # YubiKey options.
    yubikey = {
      enable = false;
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
      enable = false;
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
      epy = true;
      eduvpn = false;
      firefox = true;
      ipycalc = false;
      lf = true;
      mpv = true;
      neovim = true;
      thunderbird = false;
      tmux = false;
      vscode = false;
      zathura = true;
    };

    # Programming languages to install.
    code = {
      bash = true;
      c = false;
      haskell = false;
      java = false;
      julia = false;
      latex = false;
      lua = true;
      nix = true;
      python = false;
      rust = false;
      tlaplus = false;
    };

  };

  # Settings for Nvidia graphics card.
  nixpkgs.config.allowUnfree = true;
  hardware.graphics.enable = true;
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
    nvidiaSettings = false;
    open = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };

}
