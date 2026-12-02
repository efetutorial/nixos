{
  config,
  lib,
  pkgs,
  ...
}:

let
  inherit (config.meow.desktop) primaryOutput;

  # GLFW on Wayland otherwise treats the first advertised output as primary.
  minecraftGlfw = (pkgs.glfw3.override { withMinecraftPatch = true; }).overrideAttrs (old: {
    pname = "glfw-minecraft-primary-dp";
    postPatch = (old.postPatch or "") + ''
      substituteInPlace src/wl_monitor.c \
        --replace-fail '_glfwInputMonitor(monitor, GLFW_CONNECTED, _GLFW_INSERT_LAST);' \
        '_glfwInputMonitor(monitor, GLFW_CONNECTED, strcmp(monitor->name, "${primaryOutput}") == 0 ? _GLFW_INSERT_FIRST : _GLFW_INSERT_LAST);'
    '';
  });
in
{
  environment.etc."minecraft-wayland/libglfw.so".source = "${minecraftGlfw}/lib/libglfw.so";

  # Existing Prism profiles use this stable path, including the global default.
  system.activationScripts.minecraftWaylandGlfw = lib.stringAfter [ "users" ] ''
    ${pkgs.coreutils}/bin/install -d -o meow -g users /home/meow/.local/share/minecraft-wayland
    ${pkgs.coreutils}/bin/ln -sfn ${minecraftGlfw} /home/meow/.local/share/minecraft-wayland/glfw
    ${pkgs.coreutils}/bin/chown -h meow:users /home/meow/.local/share/minecraft-wayland/glfw
  '';
}
