-- You can add your own plugins here or in other files in this directory!
return {
	{
		"zbirenbaum/copilot.lua",
		dependencies = { "copilotlsp-nvim/copilot-lsp" },
		cmd = "Copilot",
		event = "InsertEnter",
		opts = {
			filetypes = {
				yaml = true,
			},
		},
	},
}
