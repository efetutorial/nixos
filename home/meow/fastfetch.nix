{ ... }:

{
  programs.fastfetch = {
    enable = true;
    settings = {
      "$schema" = "https://github.com/fastfetch-cli/fastfetch/raw/dev/doc/json_schema.json";
      logo = {
        type = "builtin";
        source = "NixOS";
        padding = {
          top = 0;
          left = 1;
          right = 3;
        };
      };
      display = {
        separator = " ";
      };
      modules = [
        {
          type = "title";
          key = " ";
          format = "{#cyan}{user-name}@{host-name}{#}";
        }
        {
          type = "separator";
        }
        {
          type = "os";
          key = "  OS";
          keyColor = "cyan";
        }
        {
          type = "kernel";
          key = "  Kernel";
          keyColor = "cyan";
        }
        "break"
        {
          type = "cpu";
          key = "  CPU";
          keyColor = "cyan";
          format = "{name~4}";
        }
        {
          type = "gpu";
          key = "󰢮  GPU";
          keyColor = "cyan";
          format = "{name~8}";
        }
        {
          type = "display";
          key = "󰍹  Displays";
          keyColor = "cyan";
          format = "{width}×{height} · {refresh-rate} Hz";
        }
        {
          type = "memory";
          key = "󰍛  RAM";
          keyColor = "cyan";
        }
        {
          type = "disk";
          key = "󰋊  Disk";
          keyColor = "cyan";
        }
        "break"
        {
          type = "packages";
          key = "󰏖  Packages";
          keyColor = "cyan";
          disabled = [
            "flatpak"
          ];
        }
        {
          type = "wm";
          key = "󱂬  WM";
          keyColor = "cyan";
        }
        "break"
        {
          type = "uptime";
          key = "󰔟  Uptime";
          keyColor = "cyan";
        }
        {
          type = "command";
          key = "  System age";
          keyColor = "cyan";
          text = "birth=$(stat -c %W /); now=$(date +%s); echo $(((now - birth) / 86400)) days";
        }
      ];
    };
  };
}
