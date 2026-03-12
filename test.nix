{ config, pkgs, ... }:

{
  imports = [ ./hardware-configuration.nix ];

  # 1. Bootloader & Kernel
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # 2. Networking (nmcli/nmtui support)
  networking.hostName = "shadow-architect"; 
  networking.networkmanager.enable = true;

  # 3. Hardware Optimization (ThinkPad Gen 9)
  services.tlp.enable = true; # Battery optimization
  services.thermald.enable = true; # Cooling management
  services.fstrim.enable = true; # SSD health for 250GB drive
  hardware.bluetooth.enable = true;

  # 4. The Sovereign UI (i3 + Emacs Focus)
  services.xserver = {
    enable = true;
    displayManager.lightdm.enable = true;
    windowManager.i3.enable = true;
    
    # Mandatory Emacs keybinding swap: Caps Lock -> Control
    xkb.options = "caps:ctrl";
  };

  # 5. User & Security
  users.users.nixos = { # Change 'nixos' to your preferred username
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "video" "audio" ];
    packages = with pkgs; [
      # Core Tools
      firefox
      kitty
      rofi
      flameshot
      obsidian
      vlc
      
      # Development (The CP & GSoC Engine)
      emacs-pgtk
      git
      gcc
      gnumake
      vscode
      kdenlive # For your YouTube content
      
      # Aesthetics
      fira-code
      fira-code-symbols
      font-awesome
    ];
  };

  # 6. Garbage Collection (Protecting the 250GB SSD)
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 7d";
  };
  nix.settings.auto-optimise-store = true;

  # 7. System Logic
  time.timeZone = "Asia/Kolkata";
  i18n.defaultLocale = "en_IN";
  
  system.stateVersion = "25.05"; # Based on your installer version
}

