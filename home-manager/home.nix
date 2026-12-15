# This is your home-manager configuration file
# Use this to configure your home environment (it replaces ~/.config/nixpkgs/home.nix)
{ pkgs, ... }: {
  # You can import other home-manager modules here
  imports = [
  ];

  home = {
    # https://nixos.wiki/wiki/FAQ/When_do_I_update_stateVersion
    stateVersion = "23.05";
    username = "kharf";
    homeDirectory = "/home/kharf";
    pointerCursor = {
      name = "Bibata-Modern-Ice";
      package = pkgs.bibata-cursors;
      size = 24;
      gtk.enable = true;
      x11.enable = true;
    };
    file = {
      ".config/umbriel/config.toml".source = ./umbriel/config.toml;
      ".config/noctalia/config.toml".source = ./noctalia/config.toml;
      ".config/noctalia/palettes/charmtone.json".source = ./noctalia/palettes/charmtone.json;
      ".config/btop/themes/charmtone.theme".source = ./btop/charmtone.theme;
      ".config/btop/themes/oxocarbon_dark.theme".source = ./btop/oxocarbon_dark.theme;
      ".alacritty.toml".source = ./alacritty/alacritty.toml;
      ".config/starship.toml".source = ./starship/starship.toml;
      ".zshrc".source = ./zsh/zshrc;
      ".config/helix/config.toml".source = ./helix/config.toml;
      ".config/helix/languages.toml".source = ./helix/languages.toml;
      ".config/helix/themes/charmtone.toml".source = ./helix/themes/charmtone.toml;
      ".config/helix/themes/oxocarbon.toml".source = ./helix/themes/oxocarbon.toml;
      ".config/k9s/skins/oxocarbon.yaml".source = ./k9s/skins/oxocarbon.yaml;
      ".config/k9s/config.yaml".source = ./k9s/config.yaml;
      ".config/sofka/config.toml".source = ./sofka/config.toml;
      ".config/jj/config.toml".source = ./jj/config.toml;
      ".config/opencode/opencode.json".source = ./opencode/opencode.json;
      ".config/opencode/cli.json" = {
        source = ./opencode/cli.json;
        force = true;
      };
      ".config/opencode/agents".source = ./opencode/agents;
      ".config/opencode/commands" = {
        source = ./opencode/commands;
        recursive = true;
      };
      ".background-image".source = ./wallpaper/purple-neon-lights.jpg;
    };
  };

  # Enable home-manager and git
  programs = {
    home-manager = {
      enable = true;
    };

    git = {
      enable = true;
      settings = {
        user = {
          name = "Kevin Fritz";
          email = "kharf1@proton.me";
        };
        url = {
          "ssh://git@github.com/mediamarktsaturn" = {
            insteadOf = "https://github.com/mediamarktsaturn";
          };
        };
      };
    };
  };

  # Nicely reload system units when changing configs
  systemd.user.startServices = "sd-switch";
}
