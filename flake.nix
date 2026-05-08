{
  description = "Build a cargo project";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      nixpkgs,
      flake-utils,
      ...
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      {
        devShells.default = pkgs.mkShell {
          hardeningDisable = [ "all" ];
          packages = [
            pkgs.gcc
            pkgs.clang
            pkgs.clang-tools
            pkgs.llvm
            pkgs.libllvm
            pkgs.lldb
            pkgs.gdb
            pkgs.cmake
            pkgs.meson
            pkgs.ninja
            pkgs.pkg-config
            pkgs.autoconf
            pkgs.automake
            pkgs.libtool
            pkgs.bear
            pkgs.ccache
            pkgs.valgrind
            pkgs.gnumake
            pkgs.binutils
            pkgs.lcov
            pkgs.gcovr
            pkgs.cppcheck
            pkgs.include-what-you-use
            pkgs.clang-analyzer
            pkgs.strace
            pkgs.ltrace
            pkgs.elfutils
            pkgs.patchelf
            pkgs.mold
            pkgs.lld
            pkgs.perf
          ];
          NIX_ENFORCE_NO_NATIVE = "";
        };
      }
    );
}
