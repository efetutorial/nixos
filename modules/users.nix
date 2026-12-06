{ inputs, pkgs, ... }:

{
  users.users.meow = {
    isNormalUser = true;
    uid = 1000;
    description = "meow";
    extraGroups = [
      "networkmanager"
      "wheel"
      "uinput"
    ];
    shell = pkgs.fish;
  };

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "before-home-manager-20261013";
    sharedModules = [ inputs.plasma-manager.homeModules.plasma-manager ];
    users.meow = import ../home/meow;
  };
}
