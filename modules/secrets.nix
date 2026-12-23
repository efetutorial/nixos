{
  config,
  inputs,
  pkgs,
  ...
}:

{
  age.identityPaths = [ "/var/lib/agenix/key.txt" ];

  age.secrets.wg0.file = ../secrets/wg0.age;
  age.secrets.forgejo = {
    file = ../secrets/forgejo.age;
    owner = "meow";
  };

  programs.git = {
    enable = true;
    config.credential."http://192.168.1.9:3666".helper =
      ''!f() { test "$1" = get && cat ${config.age.secrets.forgejo.path}; }; f'';
  };

  environment.systemPackages = [
    inputs.agenix.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];
}
