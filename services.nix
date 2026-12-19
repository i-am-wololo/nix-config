{config, lib, pkgs, ...} : {
	services = {
		udev = {
			packages = [pkgs.sane-airscan];
			extraRules = ''
    SUBSYSTEM=="input", ATTRS{idVendor}=="2dc8", ATTRS{idProduct}=="3106", MODE="0660", GROUP="input"
			'';
		};
		avahi.enable =true;
		avahi.nssmdns4 = true;
		i2pd = {
			enable = true;
			proto = {
				http = {
					enable = true;
				};

				httpProxy = {
					enable = true;
				};
				socksProxy = {
					enable = true;
				};
			};
		};
		fprintd.enable = true;

		flatpak.enable = true;
		gnome.gnome-keyring.enable = true;

		displayManager = {
				# ly = {
				# 	enable = false;
				# };
				gdm = {
					enable = true; 
				};

				sddm = {
					enable = false; 
					wayland = {
						enable = true;
					};
				};

				autoLogin = {
					enable = true;
					user = "wololo";
				};
			};
		tlp = {
			enable = true;
			settings = {
				START_CHARGE_THRESH_BAT0 = 75;
				STOP_CHARGE_THRESH_BAT0 = 80;
				START_CHARGE_THRESH_BAT1 = 75;
				STOP_CHARGE_THRESH_BAT1 = 80;

				CPU_SCALING_GOVERNOR_ON_AC = "performance";
				CPU_SCALING_GOVERNOR_ON_BAT = "powersave";
				CPU_ENERGY_PERF_POLICY_ON_AC = "performance";
				CPU_ENERGY_PERF_POLICY_ON_BAT = "balance_power";
				PLATFORM_PROFILE_ON_AC = "performance";
				PLATFORM_PROFILE_ON_BAT = "low-power";

				RUNTIME_PM_ON_AC = "on";
				RUNTIME_PM_ON_BAT = "auto";
				WIFI_PWR_ON_BAT = "on";
			};
		};
		udisks2 = {
			enable = true;
		};
		joycond = {
			enable = true;
		};
		sunshine = {
			enable = true;
			capSysAdmin = true;
			openFirewall = true;
		};
	};

	security.polkit.enable = true;
	security.pam.services.login.enableGnomeKeyring = true;
	security.pam.services.gdm.enableGnomeKeyring = true;
}

