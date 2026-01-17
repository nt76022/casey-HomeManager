{ config, pkgs, ... }:

{
  ########################################
  # 1. IDENTITY
  ########################################
  home.username = "casey";
  home.homeDirectory = "/home/casey";

  ########################################
  # 2. STATE VERSION (MUST EXIST)
  ########################################
  home.stateVersion = "24.11";

  ########################################
  # 3. ENABLE FONTCONFIG (REQUIRED)
  ########################################
  fonts.fontconfig.enable = true;

  ########################################
  # 4. USER PACKAGES
  ########################################
  home.packages = with pkgs; [
    # Core
    git
    tmux
    vim
    neovim
    wget
    curl

    # Terminal / UI
    kitty
    rofi
    waybar
    waypaper

    # Wayland / Hyprland
    hyprland
    hyprlock
    swww

    # Clipboard / screenshots
    wl-clipboard
    grim
    slurp
    swappy

    # Utilities
    anki
    pokemonsay
    pywal
    pavucontrol
    cmatrix

    # ✅ Nerd Fonts (SIMPLE, STABLE)
    nerd-fonts.jetbrains-mono
    nerd-fonts.fira-code
  ];

  ########################################
  # 5. DOTFILES (HOME MANAGER OWNS ~/.config)
  ########################################
  xdg.configFile = {
    "hypr".source     = ../config/hypr;
    "waybar".source   = ../config/waybar;
    "rofi".source     = ../config/rofi;
    "kitty".source    = ../config/kitty;
   # "tmux".source     = ../config/tmux;
    "vim".source      = ../config/vim;
    "waypaper".source = ../config/waypaper;
  };

  ########################################
  # 6. ENVIRONMENT VARIABLES
  ########################################
  home.sessionVariables = {
    EDITOR   = "vim";
    VISUAL   = "vim";
    TERMINAL = "kitty";
    BROWSER  = "firefox";
  };

  ########################################
  # 7. PATH (DECLARATIVE)
  ########################################
  home.sessionPath = [
    "$HOME/.local/bin"
  ];

  ########################################
  # 8. SHELL CONFIG (STARTUP LOGIC)
  ########################################
  programs.bash = {
    enable = true;

    initExtra = ''
      pokemonsay "Welcome back, Casey!"

      clear() {
        command clear
        pokemonsay "Welcome back, Casey!"
      }

      if [ -f "$HOME/.cache/wal/sequences" ]; then
        cat "$HOME/.cache/wal/sequences"
      fi
    '';
  };

  ########################################
  # 9. PROGRAM MODULES
  ########################################
  programs.git = {
    enable = true;
    settings = {
      user.name  = "Casey Robinson";
      user.email = "cj.robinson76022@gmail.com";
    };
  };

  programs.tmux = {
    enable = true;
    terminal = "screen-256color";
    clock24 = true;
  };

  ########################################
  # 10. HOME MANAGER MANAGES ITSELF
  ########################################
  programs.home-manager.enable = true;
}

