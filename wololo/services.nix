{pkgs,  ...} : {
	services = {
		mpd = {
			enable = false;
			musicDirectory = "/home/wololo/Music";
		};
		easyeffects = {
			enable = false;
		};
		gnome-keyring.enable = true;
		udiskie = {
			enable = true;
		};

	gpg-agent = {
		enable = true;
		enableZshIntegration = true;
		pinentry = {
			package = pkgs.pinentry-curses;
		};
	};
	};
}
