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
}
