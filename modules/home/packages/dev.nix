{ pkgs, ... }:
{
  home.packages = with pkgs; [
    ## Lsp
    nixd # nix

    ## formatting
    nixfmt
    nixpkgs-fmt
    shfmt
    treefmt

    ## C / C++
    cmake
    gcc
    gdb
    # gef
    gnumake
    nasm
    perf
    valgrind
    # llvmPackages_20.clang-tools

    ## Editors
    emacs
    emacsPackages.evil

    ## Version control
    # jujutsu

    ## Python
    python3
    python312Packages.ipython

    ## Rust
    rustup

    ## Go
    go

    ## JavaScript / TypeScript
    bun
    nodejs

    ## Lua
    lua5_1
    luarocks

    ## Compatibility
    wine
  ];
}
