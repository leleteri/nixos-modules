{...}: {
  flake.homeModules.zsh = {
    pkgs,
    lib,
    ...
  }: {
    programs.zsh = {
      enable = true;
      enableCompletion = true;
      syntaxHighlighting.enable = true;
      defaultKeymap = "viins";

      autosuggestion = {
        enable = true;
        strategy = ["history" "completion"];
      };

      historySubstringSearch = {
        enable = true;
        searchUpKey = ["^[[A" "^[OA"];
        searchDownKey = ["^[[B" "^[OB"];
      };

      history = {
        size = 100000;
        save = 100000;
        share = true; # share history between open shells, like fish
        ignoreAllDups = true;
        ignoreSpace = true;
        extended = true;
      };

      initContent = ''
        zmodload zsh/complist
        autoload -Uz edit-command-line
        zle -N edit-command-line

        # ---- vim modes ----
        bindkey -M vicmd 'v' edit-command-line
        bindkey -M viins '^?' backward-delete-char

        # ---- options ----
        setopt complete_in_word always_to_end

        # ---- word movement / deletion ----
        bindkey '^[[1;5D' backward-word      # ctrl+left
        bindkey '^[[1;5C' forward-word       # ctrl+right (also accepts one suggestion word)
        bindkey '^h'      backward-kill-word # ctrl+backspace
        bindkey '^[[3;5~' kill-word          # ctrl+delete

        # ---- home / end / delete via terminfo (works across terminals) ----
        bindkey "''${terminfo[khome]}" beginning-of-line
        bindkey "''${terminfo[kend]}"  end-of-line
        bindkey "''${terminfo[kdch1]}" delete-char

        # alt+s: toggle sudo at start of line
        _sudo_toggle() {
          if [[ $BUFFER == sudo\ * ]]; then
            BUFFER=''${BUFFER#sudo }
          else
            BUFFER="sudo $BUFFER"
          fi
          CURSOR=''${#BUFFER}
          zle redisplay
        }
        zle -N _sudo_toggle
        bindkey '^[s' _sudo_toggle
        bindkey -M vicmd '^[s' _sudo_toggle

        # ---- word characters: stop at / . - _ etc. ----
        WORDCHARS='''

        # ---- completion ----
        # case-insensitive, then partial-word (f.b -> foo.bar), then substring
        zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=*' 'l:|=* r:|=*'
        zstyle ':completion:*' group-name '''
        zstyle ':completion:*:descriptions' format '%F{yellow}%d%f'
        zstyle ':completion:*' special-dirs true
        zstyle ':completion:*' use-cache yes
        zstyle ':completion:*' cache-path "$HOME/.cache/zsh/zcompcache"
      '';

      plugins = [
        {
          name = "fzf-tab";
          src = pkgs.zsh-fzf-tab;
          file = "share/fzf-tab/fzf-tab.plugin.zsh";
        }
      ];
    };

    programs.starship = {
      enable = true;
      enableZshIntegration = true;
      settings.status = {
        disabled = false;
        pipestatus = true;
        symbol = "";
        style = "bold red";
        format = "[(\\[SIG$signal_name\\] )$status]($style)";
        pipestatus_segment_format = "[$status]($style)";
        pipestatus_format = "$pipestatus => [(\\[SIG$signal_name\\] )$status]($style)";
        pipestatus_separator = "|";
      };
    };

    programs.fzf = {
      enable = true;
      enableZshIntegration = true;
    };

    programs.lsd = {
      enable = true;
      enableZshIntegration = true;
    };

    programs.nix-your-shell = {
      enable = true;
      enableZshIntegration = true;
    };
  };
}
