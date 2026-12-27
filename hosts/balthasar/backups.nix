{ config, inputs, ... }:

# Nightly restic backup of /home to Backblaze B2, the desktop half of
# hosts/melchior/services/backups.nix. It has its own bucket and key, so
# neither machine can read or delete the other's backups.
#
# This is a systemd *user* timer (balthasar is home-manager only): it runs
# while alongo is logged in, and Persistent catches up on a missed night.
let
  home = config.home.homeDirectory;
in
{
  imports = [ inputs.sops-nix.homeManagerModules.sops ];

  sops = {
    defaultSopsFile = ../../secrets/balthasar.yaml;
    # No host key here (see .sops.yaml); the personal key decrypts.
    age.keyFile = "${config.xdg.configHome}/sops/age/personal.txt";
    secrets."restic/password" = { };
    secrets."restic/env" = { };
  };

  services.restic = {
    enable = true;
    backups.balthasar = {
      paths = [ home ];
      exclude = [
        # NFS automount of melchior, which backs itself up.
        "${home}/melchior"

        # Re-downloadable. Steam's compatdata stays in: game saves live there.
        "${home}/.local/share/Steam/steamapps/common"
        "${home}/.local/share/Steam/steamapps/downloading"
        "${home}/.local/share/Steam/steamapps/shadercache"
        "${home}/.local/share/Steam/steamapps/workshop"
        "${home}/.local/share/Steam/ubuntu12_*"
        "${home}/.local/share/Steam/steamrt64"
        "${home}/.local/share/Steam/package"
        "${home}/.local/share/Steam/steamui"
        "${home}/.local/share/Steam/config/htmlcache"
        "${home}/.local/share/PrismLauncher/cache"
        "${home}/.local/share/nvim/mason"
        "${home}/.local/share/mise"
        "${home}/.local/share/pnpm"
        "${home}/.rustup"
        "${home}/.cargo/registry"
        "${home}/.bun/install"
        "${home}/.gradle"
        "node_modules"

        # Caches and trash.
        "${home}/.cache"
        "${home}/.local/share/Trash"
        "${home}/Calibre Library/.caltrash"
        "${home}/.config/**/Cache"
        "${home}/.config/**/Code Cache"
        "${home}/.config/**/GPUCache"
      ];
      extraBackupArgs = [ "--one-file-system" ];
      repository = "b2:balthasar-backups:/";
      passwordFile = config.sops.secrets."restic/password".path;
      environmentFile = config.sops.secrets."restic/env".path;
      initialize = true;
      pruneOpts = [
        "--keep-daily 7"
        "--keep-weekly 4"
        "--keep-monthly 6"
      ];
      timerConfig = {
        OnCalendar = "daily";
        Persistent = true;
        RandomizedDelaySec = "1h";
      };
    };
  };

  # A catch-up run at login must not start before the secrets are decrypted.
  systemd.user.services.restic-backups-balthasar.Unit = {
    Wants = [ "sops-nix.service" ];
    After = [ "sops-nix.service" ];
  };
}
