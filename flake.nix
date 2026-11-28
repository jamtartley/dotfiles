{
  description = "Minimal bspwm desktop in a NixOS VM";

  # Pin the NixOS 26.05 channel revision for reproducible builds.
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/5b31ff946309736077f0c4ee23bb85d0a0a1c181";

  outputs = { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      vm = nixpkgs.lib.nixosSystem {
        inherit system;
        modules = [ ./nixos/vm.nix ];
      };
    in {
      nixosConfigurations.bspwm-vm = vm;
      apps.${system}.default = {
        type = "app";
        program = "${vm.config.system.build.vm}/bin/run-bspwm-vm-vm";
      };
    };
}
