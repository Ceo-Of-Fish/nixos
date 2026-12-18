{ pkgs, config, lib, ... }:
{
  options.modules.fish.enable =
    lib.mkEnableOption "Fish";

  config = lib.mkIf config.modules.fish.enable {
    programs.fish = {
      enable = true;
      interactiveShellInit = ''
        set fish_greeting # Disable greeting

        function nu_pipe
          # We use -c to execute the 'input' command specifically
          eval $argv | nu -c "input"
        end
      '';
      shellInit = ''
        set -gx SSH_AUTH_SOCK /home/banana/.bitwarden-ssh-agent.sock
      '';
      shellAbbrs = { # will replace the shortcut into full commands
        gc = "git commit -a";
        ga = "git add -A ./";
        gp = "git push";
        daos = "doas";
        dsoa = "doas";
        dsao = "doas";
      };
      shellAliases = { # will act like a alise and not replace it
#       update = "nix-shell -p npins --quiet --run 'doas npins -d /etc/nixos/npins/ update'";
#       upgrade-all = "nix-shell -p npins --quiet --run 'doas npins -d /etc/nixos/npins/ update && doas nixos-rebuild switch'";
#       upgrade = "doas nixos-rebuild switch";
        cd = "z";
        ll = "ls -la";
        build-iso = "nix-build '<nixpkgs/nixos>' -A config.system.build.isoImage -I nixos-config=/etc/nixos/nixos-iso/iso.nix";
        vi = "echo 'nah fam, opeing in nano' && sleep 2 && nano";
        vim = "echo 'nah fam, opeing in nano' && sleep 2 && nano";
        nvim = "echo 'nah fam, opeing in nano' && sleep 2 && nano";
        upgrade = "nh os switch -f '<nixpkgs/nixos>'";
      };
    };
    documentation.man.cache.enable = false; # saves some time on each rebuild
    environment.systemPackages = with pkgs; [
      fishPlugins.done
      fishPlugins.fzf-fish
      fishPlugins.bass
      fishPlugins.forgit
      fishPlugins.hydro
      fzf
      fishPlugins.grc
      grc
    ];

    # The cooler cd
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

    fonts.packages = with pkgs; [
      nerd-fonts.fira-code  # Or whichever font you prefer 
    ];
  };
}
