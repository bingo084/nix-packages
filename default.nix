{ pkgs ? import <nixpkgs> {} }:
{
  cheese-tiger = pkgs.callPackage ./pkgs/cheese-tiger/package.nix {};
  mactahoe-icon-theme = pkgs.callPackage ./pkgs/mactahoe-icon-theme/package.nix {};
  mark-shot = pkgs.callPackage ./pkgs/mark-shot/package.nix {};
  qml-niri = pkgs.callPackage ./pkgs/qml-niri/package.nix {};
}
