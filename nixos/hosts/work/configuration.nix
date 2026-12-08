{ config, lib, pkgs, username, ... }: 

{
  # Nix-darwin state version
  system.stateVersion = 6;

  # Enable nix flakes
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  environment.systemPackages = with pkgs; [
    git vim wget gnupg pinentry_mac
  ];

  # Non-interactive shells (Rex panes, popups) never read ~/.zshrc, so the default editor is set here.
  environment.variables.EDITOR = "nvim";

  security.pam.services.sudo_local = {
    touchIdAuth = true;
    reattach = true;
  };

  system.primaryUser = username;
  users.users.${username}.shell = pkgs.zsh;
}
