{
  description = "Typed Lisp language and compiler bootstrap, implemented in V";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    # Reuse the published profile at the exact v-basics revision inspected
    # during bootstrap. Update the flake lock when intentionally upgrading it.
    rscodeProfile.url = "github:sguzman/v-basics/b7609706b79ad2e15972c2402ab656aebbbd574f";
    rscodeProfile.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { rscodeProfile, ... }:
    let
      system = "x86_64-linux";
      rscodeV = rscodeProfile.packages.${system}.rscode-v;
    in {
      packages.${system}.rscode-v = rscodeV;

      apps.${system}.rscode-v = {
        type = "app";
        program = "${rscodeV}/bin/rscode-v";
      };

      devShells.${system}.default = rscodeProfile.devShells.${system}.default;
    };
}
