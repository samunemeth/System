# --- Power Management ---

{
  config,
  pkgs,
  lib,
  globals,
  ...
}:
{

  options.modules = {
    system.hibernation = lib.mkOption {
      type = lib.types.bool;
      default = false;
      example = true;
      description = ''
        Allows the machine to hibernate.
      '';
    };
    system.powerTuning = lib.mkOption {
      type = lib.types.bool;
      default = false;
      example = true;
      description = ''
        Enables automatic power tuning via powertop.
        This sometimes messes up peripherals and HID devices, so it is
        only recommended to be used on laptops.
      '';
    };
  };

  config = {

    # Enable power management for sleep and hibernation.
    powerManagement.enable = true;

    # Set the CPU frequency governor.
    # NOTE: It seems that changing this while the machine is running is not
    # > possible using the `cpupoewer` utility.
    # TODO: Make this a per-machine option.
    powerManagement.cpuFreqGovernor = "ondemand";

    # Enable automatic power tuning as per the setting.
    # Add package to path if already installed.
    powerManagement.powertop.enable = config.modules.system.powerTuning;
    environment.systemPackages = lib.mkIf config.modules.system.powerTuning [ pkgs.powertop ];

    # Enable power management support via Upower.
    services.upower = {
      enable = true;

      # If battery level is critically low, enter hybrid sleep.
      usePercentageForPolicy = true;
      percentageAction = 2;
      criticalPowerAction = "HybridSleep";

    };

    services.logind.settings.Login =

      # Assert that if hibernation is allowed, there has to be a swap device.
      assert lib.assertMsg (
        !(config.modules.system.hibernation) || (lib.lists.length config.swapDevices != 0)
      ) "Hibernation without a swap device is not possible.";

      # Configure power actions on different events.
      {
        HandleLidSwitch = if config.modules.system.hibernation then "suspend-then-hibernate" else "suspend";
        HandleLidSwitchExternalPower = "ignore";
        HandlePowerKey = "ignore";
        HandlePowerKeyLongPress = "poweroff";
      };

    systemd.sleep.settings.Sleep =

      # NOTE: Your system might have an option to enter a deeper sleep mode.
      {
        HibernateDelaySec = "20m";
        SuspendState = "mem";
      }

      # Disable hibernation if not enabled explicitly.
      // lib.attrsets.optionalAttrs (!config.modules.system.hibernation) {
        AllowHibernation = "no";
        AllowSuspendThenHibernate = "no";
      };

  };
}
