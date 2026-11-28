{ pkgs, ... }:
{
  networking.hostName = "bspwm-vm";
  system.stateVersion = "26.05";

  virtualisation.vmVariant.virtualisation = {
    memorySize = 3072;
    cores = 2;
    resolution = { x = 1280; y = 800; };
  };

  users.users.demo.isNormalUser = true;
  services.displayManager = {
    autoLogin = { enable = true; user = "demo"; };
    defaultSession = "none+bspwm";
  };
  services.xserver = {
    enable = true;
    displayManager.lightdm.enable = true;
    windowManager.bspwm = {
      enable = true;
      configFile = pkgs.writeShellScript "bspwmrc" (builtins.readFile ./bspwmrc);
      sxhkd.configFile = ./sxhkdrc;
    };
  };

  environment.systemPackages = with pkgs; [ ghostty rofi ];
}
