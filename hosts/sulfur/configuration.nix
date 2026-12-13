# --- Configuration for Sulfur ---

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
      hibernation = false;
      powerTuning = true;
      fprint = false;
      autoMountDrives = true;
    };

    # Boot options.
    boot = {
      silentBoot = true;
      luksPrompt = true;
      autoLogin = true;
      secureboot = false; # Turn off before first boot!
      latestKernel = true;
    };

    # Locale options.
    locale = {
      timeZone = "Europe/Budapest";
      keyboardLayouts = [
        "us"
        "hu 102_qwerty_comma_nodead"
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
      enable = false;
      specialisation = true;
    };

    # General package options.
    packages = {
      lowPriority = true;
      manuals = false;
    };

    # Apps to install.
    apps = {
      alacritty = true;
      dmenu = true;
      epy = false;
      eduvpn = false;
      firefox = true;
      ipycalc = false;
      lf = true;
      mpv = true;
      neovim = true;
      thunderbird = false;
      tmux = true;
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
      python = true;
      rust = false;
      tlaplus = false;
    };

  };

  # Needs different scaling in the boot loader.
  boot.loader.systemd-boot.consoleMode = "keep";

  # Only enable integrated graphics, as it suffices for most tasks, and has
  # greatly reduced power usage.
  hardware.graphics.enable = true;
  services.xserver.videoDrivers = [ "modesetting" ];

  # Force remove Nvidia graphics drivers.
  boot.blacklistedKernelModules = [
    "nouveau"
    "nvidiafb"
  ];

}
