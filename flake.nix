{
  description = "FieldCraft AppImage packaged for NixOS";
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  outputs = { nixpkgs, ... }: {
    packages.x86_64-linux = rec {
      fieldcraft = nixpkgs.legacyPackages.x86_64-linux.callPackage ./package.nix { };
      default = fieldcraft;
    };
    nixosModules.default = { lib, pkgs, config, ... }: {
      options.programs.fieldcraft.enable = lib.mkEnableOption "FieldCraft";
      config = lib.mkIf config.programs.fieldcraft.enable {
        environment.systemPackages = [ (pkgs.callPackage ./package.nix { }) ];
      };
    };
  };
}
