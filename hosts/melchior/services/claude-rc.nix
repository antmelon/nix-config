{ ... }:

# A Claude Code Remote Control server in melchior's clone of this repo, so
# sessions on the always-on box can be started and steered from the Claude
# mobile app or claude.ai/code. Claude Code is the native install in
# ~/.local/bin (it updates itself), not a Nix package; this only runs it.
# The directory must stay trusted in ~/.claude.json (run `claude` there once),
# and Remote Control refuses $HOME itself.
{
  # Without lingering, alongo's user services stop when no one is logged in.
  users.users.alongo.linger = true;

  home-manager.users.alongo.systemd.user.services.claude-rc = {
    Unit.Description = "Claude Remote Control in ~/.config/nix-config";
    Service = {
      WorkingDirectory = "%h/.config/nix-config";
      ExecStart = "%h/.local/bin/claude remote-control";
      # The user manager's PATH is nearly empty on NixOS. Sessions need the
      # system and per-user profiles, and /run/wrappers for sudo.
      Environment = "PATH=/run/wrappers/bin:%h/.local/bin:/etc/profiles/per-user/alongo/bin:/run/current-system/sw/bin";
      # Retries cover the network or claude.ai not being up yet at boot.
      Restart = "always";
      RestartSec = 30;
    };
    Install.WantedBy = [ "default.target" ];
  };
}
