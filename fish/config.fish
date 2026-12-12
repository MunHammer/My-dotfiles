if status is-interactive
    if set -q ZELLIJ
    else
        exec zellij
    end

    # path

    fish_add_path ~/.cargo/bin
    fish_add_path ~/.local/bin
    fish_add_path ~/.local/bin
    fish_add_path ~/.nix-profile/bin

    # aliases
    alias bat="bat -p"
    alias eza="eza --icons --git --icons=auto --group-directories-first -gh"
    alias clang="clang -Wall -Wextra -Wpedantic -Wconversion -Wshadow"
    # abbreviations
    # Programming languages
    abbr -a -- rust cargo run
    abbr -a -- release cargo run --release
    abbr -a -- release-c clang -O3

    # Quality of life
    abbr -a -- cat bat
    abbr -a -- ls eza
    abbr -a -- tree eza -T
    abbr -a -- trash gio trash
    abbr -a -- cd z
    abbr -a -- grep rg

    # Helix key bindings
    fish_helix_key_bindings

    # Setting up zoxide
    zoxide init fish | source

    # setting up starship
    starship init fish | source

    # sets up home manager
    fenv ". $HOME/.nix-profile/etc/profile.d/hm-session-vars.sh"

    # running fastfetch
    fastfetch

    # displays an intro message
    set -g fish_greeting "Hello & thank you for believing that I have good enough dotfiles for you to use
    Also, open $XDG_CONFIG_HOME/fish/config.fish & edit the second to last line to change this greeting"
end
