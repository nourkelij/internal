{
  description = "Dev shell for Kamal 2.8.2";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.05";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      self,
      nixpkgs,
      flake-utils,
    }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs { inherit system; };
      in
      {
        formatter = pkgs.nixfmt-tree;
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            ruby_3_3
          ];

          shellHook = ''
            set -e

            # Per-project writable gem dir
            export GEM_HOME="$PWD/.gem"
            export GEM_PATH="$GEM_HOME"
            export PATH="$GEM_HOME/bin:$PATH"
            mkdir -p "$GEM_HOME/bin"

            # Install Kamal 2.8.2 if missing
            if ! gem list -i kamal -v 2.8.2 >/dev/null 2>&1; then
              echo "Installing Kamal 2.8.2 into $GEM_HOME ..."
              gem install kamal -v 2.8.2
            fi
          '';
        };
      }
    );
}
