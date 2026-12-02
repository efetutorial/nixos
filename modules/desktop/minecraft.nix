{
  config,
  pkgs,
  ...
}:

let
  inherit (config.meow.desktop) primaryOutput;
  minecraftData = "${config.users.users.meow.home}/.local/share/minecraft-wayland";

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
  systemd.tmpfiles.settings.minecraft-wayland = {
    "${minecraftData}".d = {
      mode = "0755";
      user = "meow";
      group = "users";
    };
    "${minecraftData}/glfw"."L+" = {
      argument = toString minecraftGlfw;
      user = "meow";
      group = "users";
    };
  };
}
