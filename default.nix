{ pkgs ? import <nixpkgs> {} }:
{
  qml-niri = pkgs.callPackage ./pkgs/qml-niri/package.nix {};
}
