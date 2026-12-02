{
  description = "ECA server from its upstream release";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system}.default = pkgs.stdenvNoCC.mkDerivation {
        pname = "eca";
        version = "0.177.0";

        src = pkgs.fetchurl {
          url = "https://github.com/editor-code-assistant/eca/releases/download/0.177.0/eca-native-static-linux-amd64.zip";
          hash = "sha256-EuqG4fAGlZhwyCRs3+X5b4L8sMcdbrJYzLPysjdXw9I=";
        };

        nativeBuildInputs = [ pkgs.unzip ];
        dontUnpack = true;

        installPhase = ''
          runHook preInstall
          mkdir -p "$out/bin"
          unzip -p "$src" eca > "$out/bin/eca"
          chmod +x "$out/bin/eca"
          runHook postInstall
        '';

        meta = {
          description = "Editor Code Assistant server";
          homepage = "https://eca.dev/";
          mainProgram = "eca";
          platforms = [ system ];
        };
      };
    };
}
