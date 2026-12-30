{
  description = "Basic flake for Godot";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  outputs = { self, nixpkgs }: 
    let
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
    in

    {
      devShells.x86_64-linux.default = pkgs.mkShell {
        packages = [
          pkgs.godot-mono
        ];
        shellHook = "echo 'Entered Godot shell!' && godot-mono &";
      };
    };
}
