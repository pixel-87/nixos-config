{ lib, config, ... }:
let
  inherit (lib.strings) concatStrings;

  cfg = config.myModules.starship;

  fmt = symbol: {
    inherit symbol;
    format = "[$symbol ]($style)";
  };
in
{
  options.myModules.starship = {
    enable = lib.mkEnableOption "starship prompt";
  };

  config = lib.mkIf cfg.enable {
    programs.starship = {
      enable = true;

      settings = {
        add_newline = true;
        format = concatStrings [
          "[╭╴](238)$os"
          "$all[╰─](237) "
        ];

        character.disabled = true;
        battery.disabled = true;
        gcloud.disabled = true;

        container = fmt "";
        python = fmt "";
        nodejs = fmt "";
        lua = fmt "";
        rust = fmt "";
        java = fmt "";
        c = fmt "";
        cpp = (fmt "") // {
          disabled = false;
        };
        golang = fmt "";
        docker_context = fmt "";
        nix_shell = fmt "";
        helm = fmt "";

        kubernetes = {
          disabled = false;
          symbol = "󱃾 ";
          format = "[$symbol$context( \\($namespace\\))]($style) ";
          style = "cyan bold";
          contexts = [
            {
              context_pattern = "arn:aws:eks:.*:cluster/(?P<cluster>.*)";
              context_alias = "$cluster";
            }
          ];
        };

        terraform = {
          symbol = "󱁢 ";
          format = "[$symbol$workspace]($style) ";
          style = "purple bold";
        };

        aws = {
          symbol = " ";
          format = "[$symbol($profile )(\\($region\\) )]($style)";
          style = "yellow bold";
        };

        direnv = {
          disabled = false;
          symbol = "󰌪 ";
          format = "[$symbol$loaded]($style) ";
          style = "yellow bold";
        };

        cmd_duration = {
          min_time = 2000;
          format = "[󱦟 $duration]($style) ";
          style = "yellow";
        };

        custom.ansible = {
          detect_files = [
            "ansible.cfg"
            "playbook.yml"
            "playbook.yaml"
            "site.yml"
            "site.yaml"
          ];
          symbol = "󱂚 ";
          format = "[$symbol]($style)";
          style = "red bold";
        };

        username = {
          style_user = "white";
          style_root = "black";
          format = "[$user]($style) ";
          show_always = true;
        };

        directory = {
          truncation_length = 3;
          truncation_symbol = "…/";
          home_symbol = " ";
          read_only_style = "197";
          read_only = " 󰌾";
          format = "at [$path]($style)[$read_only]($read_only_style) ";

          substitutions = {
            "Documents" = "󰈙 Documents";
            "Downloads" = " Downloads";
            "Music" = " Music";
            "Pictures" = " Pictures";
            "Videos" = " Videos";
            "code" = " code";
            ".config" = " .config";
          };
        };

        os = {
          disabled = false;
          style = "bold white";
          format = "[$symbol]($style)";

          symbols = {
            Arch = " ";
            Artix = " ";
            Debian = " ";
            EndeavourOS = " ";
            Fedora = " ";
            NixOS = " ";
            openSUSE = " ";
            SUSE = " ";
            Ubuntu = " ";
            Raspbian = " ";
            Gentoo = " ";
            CentOS = " ";
            Mint = " ";
            Alpine = " ";
            Manjaro = " ";
            Macos = " ";
            Linux = " ";
            Windows = " ";
          };
        };

        git_branch = {
          symbol = " ";
          format = "on [$symbol$branch]($style) ";
          truncation_length = 4;
          truncation_symbol = "…/";
          style = "bold green";
        };

        git_status = {
          format = "[\\($all_status$ahead_behind\\)]($style) ";
          style = "bold green";
          conflicted = "󰞇 ";
          up_to_date = "✓ ";
          untracked = " ";
          ahead = "⇡\${count}";
          diverged = "⇕⇡\${ahead_count}⇣\${behind_count}";
          behind = "⇣\${count}";
          stashed = "󰏗 ";
          modified = " ";
          staged = "[++\\($count\\)](green)";
          renamed = " ";
          deleted = " ";
        };
      };
    };
  };
}
