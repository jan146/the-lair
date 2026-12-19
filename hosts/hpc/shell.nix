let
    nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/tarball/nixos-unstable";
    pkgs = import nixpkgs { config = {}; overlays = []; };
in

pkgs.mkShellNoCC {
    packages = with pkgs; [
        neovim
        tree-sitter
        ripgrep
        unzip
        nodejs
        python3
        cargo
        gcc
        zsh
        oh-my-zsh
        zsh-autosuggestions
        zsh-powerlevel10k
        zsh-completions
        tree
        diskonaut-ng
        tmux
        btop
        fastfetch
    ];
    shellHook = ''
        # Zsh
        export ZSH_BIN="${pkgs.zsh}/bin/zsh"

        # Oh My Zsh
        export ZSH="${pkgs.oh-my-zsh}/share/oh-my-zsh"

        # Plugins
        export ZSH_AUTOSUGGESTIONS="${pkgs.zsh-autosuggestions}/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
        export POWERLEVEL10K="${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme"

        # Completions
        export ZSH_COMPLETIONS="${pkgs.zsh-completions}/share/zsh/site-functions"
    '';
}
