{ pkgs, ... }:

{
  users.users.meow = {
    isNormalUser = true;
    description = "meow";
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
    shell = pkgs.fish;
  };
}
