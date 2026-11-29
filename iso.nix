{ pkgs, ... }:
{
  imports = [
    <nixpkgs/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix>
  ];

  services.xserver.enable = true;
  services.xserver.displayManager.lightdm.enable = true;
  services.xserver.desktopManager.xfce.enable = true;
  services.displayManager.defaultSession = "xfce";
  boot.supportedFilesystems = [ "bcachefs" ];

  environment.systemPackages = with pkgs; [
    /* fish shell */
    fishPlugins.done
    fishPlugins.fzf-fish
    fishPlugins.bass
    fishPlugins.forgit
    fishPlugins.hydro
    fzf
    fishPlugins.grc
    grc
    /* bcachefs */
    bcachefs-tools
    keyutils
    util-linux
    gptfdisk
    parted
    dosfstools
    /* Nixos-setup script */
    (writeShellApplication {
      name = "nixos-setup";
      runtimeInputs = [ git ];
      text = builtins.readFile ./shell-scripts/nixos-setup.sh;
    })
  ];

  users.users.banana = {
    isNormalUser = true;
    description = "banana";
    extraGroups = [ "networkmanager" ];
    shell = pkgs.fish; # sets the shell to Fish
    hashedPassword = "$y$j9T$qP7YbP6m9XvBHtNefreRw1$Hvb/QJGojtts.30jB7BzUOTdLXXeYs0LNox5FCcrQl6"; # password is "password"
  };

  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      set fish_greeting "Welcome! to setup nixos, run nixos-setup orrr you can do it manully I guess :P"

      function nu_pipe
        # We use -c to execute the 'input' command specifically
        eval $argv | nu -c "input"
      end
    '';
    shellAbbrs = { # will replace the shortcut into full commands
    };
    shellAliases = { # will act like a alise and not replace it
      cd = "z";
      ll = "ls -la";
    };
  };

  programs.zoxide = {
    enable = true;
    enableFishIntegration = true;
  };


  # Starship
  programs.starship = {
    enable = true;

    # This automatically generates the starship.toml file for you
    settings = {
      add_newline = true;

      # Example customization: changing the prompt symbol
      character = {
        success_symbol = "[➜](bold green)";
        error_symbol = "[➜](bold red)";
      };

      # Example: Customize the directory display
      directory = {
        truncation_length = 3;
        truncate_to_repo = true;
      };
    };
  };

  # 4. (Optional) Add a Nerd Font so Starship icons render correctly
  fonts.packages = with pkgs; [
    nerd-fonts.fira-code  # Or whichever font you prefer
  ];
}
