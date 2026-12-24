{ lib, config, pkgs, ... }:

{
  options = {

  };

  config = {
    # Define a user account. Don't forget to set a password with ‘passwd’.
    users.users.randa = {
      openssh.authorizedKeys.keys = [
        # only accepted from the phone hotspot (iPhone range), change it if the phone changes
        "from=\"172.20.10.0/28\" ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAILBrgKMKJYuicSXet4/fA/7pOkqM6IvxBiK18BYvZb8m laptop"
      ];
      isNormalUser = true;
      initialPassword = "12345";
      description = "Leonardo Randacio";
      extraGroups = [ "networkmanager" "wheel" "video" "audio" ];
      shell = pkgs.zsh;
      linger = true;
      packages = with pkgs; [
      ];
    };

    # Let Claude Code on the laptop restart or turn off this PC over SSH without a password.
    # Only these exact commands are allowed.
    security.sudo.extraRules = [
      {
        users = [ "randa" ];
        commands = [
          {
            command = "/run/current-system/sw/bin/systemctl reboot";
            options = [ "NOPASSWD" ];
          }
          {
            command = "/run/current-system/sw/bin/systemctl poweroff";
            options = [ "NOPASSWD" ];
          }
        ];
      }
    ];

  };
}
