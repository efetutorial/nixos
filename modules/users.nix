{ pkgs, ... }:

{
  users.users.meow = {
    isNormalUser = true;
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
    users.meow = import ../home/meow;
  };
}
