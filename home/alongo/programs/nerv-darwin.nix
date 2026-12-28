{ lib, pkgs, ... }:

# The NERV look on casper: terminal colours, font, Claude Code and Spotify
# themes. A port of the `evangelion` palette from the desktop rice (nerv-rice,
# colors.toml); the shell itself is Quickshell/Hyprland and can't run on macOS.
# nvim, starship and the fish greeting are NERV on every host already.
#
# Imported from darwin.nix only.
let
  palette = {
    background       = "#0a0a0a";
    foreground       = "#e8c88a";
    brightForeground = "#fff2d5";
    accent           = "#ff6b1a";
    selection        = "#3a2a14";
    muted            = "#585045";
  };

  # ANSI 0-15.
  ansi = [
    palette.background "#ff3b30" "#3ddc84" "#ffc145"
    "#4a9ebf"          "#c77dff" "#5fd3d3" palette.foreground
    palette.muted      "#ff6659" "#6be89f" "#ffd873"
    "#7ec4e0"          "#dba3ff" "#8bece0" palette.brightForeground
  ];

  # "#rrggbb" -> iTerm2's colour dictionary.
  itermColor = hex:
    let channel = i: lib.fromHexString (builtins.substring i 2 hex) / 255.0;
    in {
      "Color Space"     = "sRGB";
      "Red Component"   = channel 1;
      "Green Component" = channel 3;
      "Blue Component"  = channel 5;
      "Alpha Component" = 1;
    };

  itermProfile = {
    Name = "NERV";
    Guid = "nerv-evangelion";
    # Everything not set here (keys, scrollback, shell) comes from this profile.
    "Dynamic Profile Parent Name" = "Default";
    "Normal Font" = "JetBrainsMonoNF-Regular 14";
    "Use Separate Colors for Light and Dark Mode" = false;
    "Background Color"    = itermColor palette.background;
    "Foreground Color"    = itermColor palette.foreground;
    "Bold Color"          = itermColor palette.brightForeground;
    "Link Color"          = itermColor palette.accent;
    "Cursor Color"        = itermColor palette.accent;
    "Cursor Text Color"   = itermColor palette.background;
    "Selection Color"     = itermColor palette.selection;
    "Selected Text Color" = itermColor palette.brightForeground;
  } // lib.listToAttrs (lib.imap0
    (i: hex: lib.nameValuePair "Ansi ${toString i} Color" (itermColor hex)) ansi);

  names = [ "black" "red" "green" "yellow" "blue" "magenta" "cyan" "white" ];
  alacrittyConfig = {
    window = {
      opacity = 0.95;
      padding = { x = 10; y = 8; };
    };
    font = {
      size = 14;
      normal.family = "JetBrainsMono Nerd Font";
    };
    colors = {
      primary   = { inherit (palette) background foreground; };
      cursor    = { text = palette.background; cursor = palette.accent; };
      selection = { text = palette.brightForeground; background = palette.selection; };
      normal    = lib.listToAttrs (lib.zipListsWith lib.nameValuePair names (lib.take 8 ansi));
      bright    = lib.listToAttrs (lib.zipListsWith lib.nameValuePair names (lib.drop 8 ansi));
    };
  };
in
{
  home.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
    alacritty   # Homebrew disabled its cask (Gatekeeper) in September 2026
  ];

  # Shows up as a "NERV" profile next to Default.
  home.file."Library/Application Support/iTerm2/DynamicProfiles/nerv.json".text =
    builtins.toJSON { Profiles = [ itermProfile ]; };

  # Not alacritty/alacritty.toml: ~/.config/alacritty is a symlink into the old
  # ~/.dotfiles repo. Alacritty reads this path too.
  xdg.configFile."alacritty.toml".source =
    (pkgs.formats.toml { }).generate "alacritty.toml" alacrittyConfig;

  # Claude Code: pick it once with /theme. Rendered from the rice's
  # claude.json.tpl.
  home.file.".claude/themes/nerv.json".source = ./nerv/claude.json;

  # Spotify, recolour only. spicetify comes from Homebrew (hosts/casper).
  xdg.configFile."spicetify/Themes/NERV/color.ini".source = ./nerv/spicetify-color.ini;
  xdg.configFile."spicetify/Themes/NERV/user.css".text = "";

  programs.fish.functions.nerv-spotify = {
    description = "Theme Spotify; run again after each Spotify update (undo: spicetify restore)";
    body = ''
      spicetify config current_theme NERV color_scheme base
      and spicetify backup apply
    '';
  };
}
