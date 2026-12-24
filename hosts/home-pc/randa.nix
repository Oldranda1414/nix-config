{ lib, config, pkgs, ... }:

{
  options = {

  };

  config = {
    # Define a user account. Don't forget to set a password with ‘passwd’.
    users.users.randa = {
      openssh.authorizedKeys.keys = [
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAILBrgKMKJYuicSXet4/fA/7pOkqM6IvxBiK18BYvZb8m laptop"
      ];
      isNormalUser = true;
      initialPassword = "12345";
      description = "Leonardo Randacio";
      extraGroups = [ "networkmanager" "wheel" "video" "audio" "docker" ];
      shell = pkgs.zsh;
      linger = true;
      packages = with pkgs; [
      ];
    };

  };
}
