{
  description = "Kubernetes用manifest定義";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixpkgs-unstable";
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };
  };

  outputs =
    { flake-parts, ... }@inputs:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "aarch64-darwin"
        "aarch64-linux"
        "x86_64-linux"
      ];

      perSystem =
        {
          config,
          pkgs,
          system,
          ...
        }:
        let
          # Skips decryption: Secrets are left out of local builds, as in CI.
          ksops = pkgs.writeShellScriptBin "ksops" "";
        in
        {
          _module.args.pkgs = import inputs.nixpkgs {
            inherit system;
          };

          devShells.default =
            pkgs.mkShell {
              packages =
                [
                  ksops
                ]
                ++ (with pkgs; [
                  age
                  curl
                  wget
                  dyff
                  gh
                  git
                  gnugrep
                  gnused
                  just
                  k9s
                  kubeconform
                  kubernetes-helm
                  kustomize
                  python313
                  python313Packages.pyyaml
                  sops
                  yq-go
                ]);
            };
        };
    };
}
