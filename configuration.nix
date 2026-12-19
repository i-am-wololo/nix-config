# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ config, pkgs, inputs,   ... }:

{

	nixpkgs.overlays = [inputs.niri.overlays.niri];
	nixpkgs.config.permittedInsecurePackages = [
                "olm-3.2.16"
  ];

  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ./nvim
      ./boot.nix
			./etc/pipewire.nix
			# ./etc/hosts.nix
			./services.nix
			# ./gnome.nix
			# ./anime.nix 
  	];
	powerManagement = {
		enable = true;
	};


  networking.hostName = "nixos"; # Define your hostname.

  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking.networkmanager.enable = true;

  # Set your time zone.
  time.timeZone = "Europe/Paris";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "fr_FR.UTF-8";
    LC_IDENTIFICATION = "fr_FR.UTF-8";
    LC_MEASUREMENT = "fr_FR.UTF-8";
    LC_MONETARY = "fr_FR.UTF-8";
    LC_NAME = "fr_FR.UTF-8";
    LC_NUMERIC = "fr_FR.UTF-8";
    LC_PAPER = "fr_FR.UTF-8";
    LC_TELEPHONE = "fr_FR.UTF-8";
    LC_TIME = "fr_FR.UTF-8";
  };

  # Enable the X11 windowing system.
  # You can disable this if you're only using the Wayland session.

	security.polkit.enable = true;

  # Enable OpenGL
  hardware.graphics.enable = true;
  hardware.graphics.enable32Bit = true;
	
	hardware.uinput.enable =  true;

	virtualisation = {
		libvirtd.enable = true;
		spiceUSBRedirection.enable = true;
		docker = {
			enable = true;	
		};
		waydroid = {
			enable = true;
		};
	};


  # Configure keymap in X11
  services.xserver.xkb = {
    layout = "fr";
    variant = "";
  };

  # Configure console keymap
  console.keyMap = "us";

  # Enable CUPS to print documents.
  services.printing.enable = true;
	hardware.sane.enable = true;
	hardware.sane.extraBackends = [ pkgs.sane-airscan ];

  # Enable Bluetooth
  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;

  # Enable sound with pipewire.
  security.rtkit.enable = true;

  # Enable touchpad support (enabled default in most desktopManager).
  # services.xserver.libinput.enable = true;

  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users.wololo = {
    isNormalUser = true;
    description = "wololo";
    extraGroups = [ "networkmanager" "wheel" "libvirtd" "gamemode" "docker" "scanner" "lp" "uinput"];
		shell = pkgs.zsh;
  };


	programs = {
		virt-manager.enable = true;
		appimage = {
			enable = true;
		};
		zsh.enable = true;
		sway.enable = true;
		niri.enable = true;
		gamemode = {
			settings = {
				custom = {
					start = ''
					${pkgs.systemd}/bin/systemctl --user stop swayidle;
					${pkgs.systemd}/bin/systemctl --user stop wlsunset;
					'';
					end = ''
					${pkgs.systemd}/bin/systemctl --user start swayidle;
					${pkgs.systemd}/bin/systemctl --user start wlsunset;
					'';

				};
			};
			enable = true;
		};
		wireshark.enable = false;
		# dconf.profiles.user.databases = [
		# 	{
		# 		settings = {
		# 			"org/gnome/mutter" = {
		# 				experimental-features = [
		# 					"scale-monitor-framebuffer"
		# 					"xwayland-native-scaling"
		# 					"variable-refresh-rate"
		# 				];
		# 			};
		# 		};
		# 	}
		# ];
	};

  # Enable Flakes
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
  #  vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
    wget
 		virtiofsd
    git
  ];

  environment.sessionVariables = rec {
    GSK_RENDERER = "gl";
  };


  environment.variables.EDITOR = "nvim";
  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;;
  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };

  # List services that you want to enable:

  services.fprintd = {
    enable = true;
		tod.driver = pkgs.libfprint-2-tod1-goodix;
  };

security.pam.services.hyprlock = {};
security.pam.services.hyprlock.rules.auth.fprintd.order = config.security.pam.services.hyprlock.rules.auth.unix.order + 51;
security.pam.services.swaylock.rules.auth.fprintd.order = config.security.pam.services.swaylock.rules.auth.unix.order + 50;

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "24.11"; # Did you read the comment?

	qt = {
		enable = true;
		platformTheme = "gnome"; # Maps Qt styling cleanly to GNOME/GTK icons
		style = "adwaita-dark";  # Or "breeze" if you prefer Plasma styling
	};
}
