{ lib, pkgs, ... }:
{
  # Keep Home Manager from generating ~/.config/nvim/init.lua so the
  # activation script below can clone the user's config into ~/.config/nvim.
  programs.neovim = {
    enable = false;
    vimAlias = true;
    defaultEditor = true;
  };

  home.activation.cloneNvimConfig = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
    nvim_repo="https://github.com/T0adSage45/nvim.git"

    clone_config() {
      target="$1"
      branch="$2"
      label="$3"

      # Keep existing checkouts and non-empty user-managed directories.
      if [ -e "$target/.git" ]; then
        return 0
      fi
      if [ -e "$target" ] && [ ! -d "$target" ]; then
        return 0
      fi
      if [ -d "$target" ] && [ -n "$(${pkgs.coreutils}/bin/ls -A "$target")" ]; then
        return 0
      fi

      tmp="$target.hm-clone-tmp"
      ${pkgs.coreutils}/bin/rm -rf "$tmp"

      attempt=1
      while [ "$attempt" -le 5 ]; do
        # Ignore the user's global git URL rewrite so a public HTTPS clone
        # does not turn into an SSH clone that needs ssh in activation's PATH.
        if GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 GIT_TERMINAL_PROMPT=0 \
          ${pkgs.coreutils}/bin/timeout 20 \
          ${pkgs.git}/bin/git clone --branch "$branch" --single-branch \
          "$nvim_repo" "$tmp"; then
          if [ -d "$target" ]; then
            ${pkgs.coreutils}/bin/rmdir "$target" 2>/dev/null || true
          fi
          if ${pkgs.coreutils}/bin/mv "$tmp" "$target"; then
            return 0
          fi
        fi

        ${pkgs.coreutils}/bin/rm -rf "$tmp"
        attempt=$((attempt + 1))
        if [ "$attempt" -le 5 ]; then
          ${pkgs.coreutils}/bin/sleep 5
        fi
      done

      warnEcho "Failed to clone $label (branch: $branch)"
    }

    # Remove the stale init.lua symlink left by programs.neovim.enable = true.
    if [ ! -e "$HOME/.config/nvim/.git" ] && [ -L "$HOME/.config/nvim/init.lua" ]; then
      case "$(${pkgs.coreutils}/bin/readlink "$HOME/.config/nvim/init.lua")" in
        /nix/store/*-home-manager-files/.config/nvim/init.lua)
          ${pkgs.coreutils}/bin/rm -f "$HOME/.config/nvim/init.lua"
          ;;
      esac
    fi

    clone_config "$HOME/.config/nvim" main "neovim config"
    clone_config "$HOME/.config/dvim" dvim "dvim config"
  '';
}
