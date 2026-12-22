{ inputs, pkgs, ... }:

{
  programs.fish.enable = true;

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
    extraSpecialArgs = { inherit inputs; };
    users.meow = import ../home/meow;
  };
}
