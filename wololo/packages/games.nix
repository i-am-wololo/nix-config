{pkgs, inputs, ...}: {
	home.packages = with pkgs; [
    	tetrio-desktop
			gamescope
			dolphin-emu
			antimicrox
			pcsx2
			shadps4-qtlauncher
			rpcs3
			umu-launcher
			nero-umu
			eden
			ppsspp
			steam-run
			steam
			cemu
			rimsort
			flycast
			mangohud
			(retroarch.withCores ( cores: with cores; [
				swanstation
				parallel-n64
			]
			
			))

	] ++ [
		inputs.prism.packages.x86_64-linux.default
	];
	# ] ++ with nu.[];
}
