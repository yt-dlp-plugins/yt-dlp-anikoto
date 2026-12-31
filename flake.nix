{
  description = "yt-dlp-anikoto";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-26.11/nixexprs.tar.zst";
  };

  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
      pyproject = fromTOML (builtins.readFile ./pyproject.toml);
    in
    {
      packages.${system}.default = pkgs.python3Packages.buildPythonPackage {

        pname = pyproject.project.name;
        version = pyproject.project.version;
        src = ./.;
        pyproject = true;

        dontCheckRuntimeDeps = true;

        build-system = [ pkgs.python3Packages.uv-build ];
        dependencies = [ pkgs.python3Packages.yt-dlp ];
      };

      devShells.${system} = {
        default = self.packages.${system}.default.overrideAttrs (oldAttrs: {
          nativeBuildInputs =
            (oldAttrs.nativeBuildInputs or [ ])
            ++ (with pkgs; [
              ruff
              uv
              yt-dlp
              curl
            ]);

          shellHook = ''
            export PYTHONPATH="$PWD:$PYTHONPATH"
          '';
        });

        mitm = pkgs.mkShellNoCC {
          packages = [ pkgs.mitmproxy ];
        };
      };
    };
}

# vi: ts=2 sw=2
