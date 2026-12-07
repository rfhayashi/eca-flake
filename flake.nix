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
        version = "0.177.1";

        src = pkgs.fetchurl {
          url = "https://github.com/editor-code-assistant/eca/releases/download/0.177.1/eca-native-static-linux-amd64.zip";
          hash = "sha256-5R33OXm7fM7x3hTkY6+2HV0NPkYNFdUR8BA7qEfTJLQ=";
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
