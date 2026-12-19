{pkgs, ...} : {
	services = {
		swayidle = {
			enable = true;
			timeouts = [
				{
					timeout = 300;
					command = "${pkgs.hyprlock}/bin/hyprlock &";
				}
				{
					timeout = 660;
					command = "${pkgs.systemd}/bin/systemctl sleep";
				}
			];

			events = {
					before-sleep = "${pkgs.hyprlock}/bin/hyprlock &";
				};
		};

		swaync = {
			enable = true;
		};
		gnome-keyring = {
			enable = true;
			components = [
				"secrets"
			];
		};

	# polkit-gnome = {
		# 	enable = true;
		# };
		
		wlsunset = {
			enable = true;
			latitude = 43.70;
			longitude = 7.26;
		};
		
	};

}
