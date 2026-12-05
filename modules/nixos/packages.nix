# System-wide packages, available to every user.
{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    vim
    wget
    git
    nixd
    nixfmt
    ntfs3g
  ];
}
