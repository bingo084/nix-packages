{ pkgs ? import <nixpkgs> {} }:
{
  mark-shot = pkgs.callPackage ./pkgs/mark-shot/package.nix {};
  qml-niri = pkgs.callPackage ./pkgs/qml-niri/package.nix {};
}
