{...} : {
	programs.nixvim.plugins = { 

		cord = {
			enable = true;
			};
		
		lazygit =  {
			enable = true;
		};

		web-devicons = {
			enable = true;
		};

		noice = {
			enable = false;
		};

		toggleterm = {
			enable = true;
			settings = {
				open_mapping.__raw = "[[<leader>t]]";
				# direction = "float";
			};
		};
	};
}
