{ ... }:

{
  # Preserve this installation's known-working bootloader. Settings from the
  # source computer are deliberately not imported.
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
}
