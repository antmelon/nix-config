{ config, lib, pkgs, ... }:

# A copy of the Obsidian vault on melchior, for Hermes. `ob` is Obsidian's own
# headless Sync client (open beta). It runs as alongo, and Hermes sees the
# result through two bindfs mounts, like the task list in hermes.nix:
#   workspace/vault      the whole vault, read-only
#   workspace/notebooks  the paper-notebook indexes, writable
# Archive is left out of the sync, so Hermes never sees it.
#
# One-time setup, as alongo in a real terminal (it asks for the Obsidian login):
#   ob login
#   ob sync-list-remote
#   ob sync-setup --path ~/vault --vault "<name>" --device-name melchior
#   ob sync-config --path ~/vault --excluded-folders Archive --configs "" --conflict-strategy conflict
#   sudo systemctl start obsidian-sync
# The login and vault key live in ~/.config/obsidian-headless.
let
  hermes = config.services.hermes-agent;
  home = "/home/alongo";
  vault = "${home}/vault";
  state = "${home}/.config/obsidian-headless";

  mountUnit = name:
    "${lib.replaceStrings [ "/" ] [ "-" ] (lib.removePrefix "/" "${hermes.workingDirectory}/${name}")}.mount";
  mounts = map mountUnit [ "vault" "notebooks" ];

  bindfs = extra: {
    fsType = "fuse.bindfs";
    options = [
      "force-user=${hermes.user}"
      "force-group=${hermes.group}"
      "nofail"
    ] ++ extra;
  };
in
{
  environment.systemPackages = [ pkgs.obsidian-headless ];

  systemd.tmpfiles.rules = [
    "d ${vault} 0700 alongo users -"
    "d ${vault}/Notebooks 0700 alongo users -"
  ];

  systemd.services.obsidian-sync = {
    description = "Obsidian Sync (headless) for ~/vault";
    wantedBy = [ "multi-user.target" ];
    wants = [ "network-online.target" ];
    after = [ "network-online.target" ];
    # Skipped until the one-time setup above has been done.
    unitConfig.ConditionPathExistsGlob = "${state}/sync/*/config.json";
    serviceConfig = {
      User = "alongo";
      Group = "users";
      ExecStart = "${pkgs.obsidian-headless}/bin/ob sync --path ${vault} --continuous";
      Restart = "always";
      RestartSec = 60;
      NoNewPrivileges = true;
      PrivateTmp = true;
      ProtectSystem = "strict";
      ReadWritePaths = [ "-${vault}" "-${state}" ];
    };
  };

  fileSystems."${hermes.workingDirectory}/vault" = {
    device = vault;
  } // bindfs [ "ro" ];

  fileSystems."${hermes.workingDirectory}/notebooks" = {
    device = "${vault}/Notebooks";
  } // bindfs [
    "create-for-user=alongo"
    "create-for-group=users"
    "chown-ignore"
    "chgrp-ignore"
  ];

  # Wants, not Requires: without the vault the agent still runs.
  systemd.services.hermes-agent = {
    wants = mounts;
    after = mounts;
  };

  # Where Hermes's bundled Obsidian skill looks.
  services.hermes-agent.environment.OBSIDIAN_VAULT_PATH = "${hermes.workingDirectory}/vault";

  # /home already has the real files.
  services.restic.backups.melchior.exclude = [
    "${hermes.workingDirectory}/vault"
    "${hermes.workingDirectory}/notebooks"
  ];
}
