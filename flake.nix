{
  description = "identity: the dev shell its submit checks run in";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/7fd4004d0511991fff3a0524856a9be09e28c5f0";

  outputs = { self, nixpkgs }:
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;

      # The version and hash must move together with tf_version and tf_sha256 in test-infra.sh.
      terraform = pkgs.stdenv.mkDerivation rec {
        pname = "terraform";
        version = "1.13.3";
        src = pkgs.fetchurl {
          url = "https://releases.hashicorp.com/terraform/${version}/terraform_${version}_linux_amd64.zip";
          sha256 = "71fc43d92ea09907be5d416d2405a6a9c2d1ceaed633f5e175c0af26e8c4b365";
        };
        nativeBuildInputs = [ pkgs.unzip ];
        sourceRoot = ".";
        dontConfigure = true;
        dontBuild = true;
        dontFixup = true;
        installPhase = "install -Dm755 terraform $out/bin/terraform";
      };
    in
    {
      devShells.x86_64-linux.default = pkgs.mkShell {
        packages = [ terraform ];
      };
    };
}
