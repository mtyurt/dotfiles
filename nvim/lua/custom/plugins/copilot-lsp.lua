-- ABOUTME: GitHub Copilot LSP integration with Next Edit Suggestions (NES)
-- ABOUTME: https://github.com/copilotlsp-nvim/copilot-lsp

return {
	"copilotlsp-nvim/copilot-lsp",
	lazy = false,
	init = function()
		-- Configure NES debounce timing (milliseconds)
		vim.g.copilot_nes_debounce = 500

		-- Enable copilot LSP server
		vim.lsp.enable("copilot_ls")

		-- Tab: Navigate/accept Next Edit Suggestion
		vim.keymap.set("n", "<tab>", function()
			local bufnr = vim.api.nvim_get_current_buf()
			local state = vim.b[bufnr].nes_state
			if state then
				local _ = require("copilot-lsp.nes").walk_cursor_start_edit()
					or (
						require("copilot-lsp.nes").apply_pending_nes()
						and require("copilot-lsp.nes").walk_cursor_end_edit()
					)
				return nil
			else
				return "<C-i>"
			end
		end, { desc = "Accept Copilot NES suggestion", expr = true })

		-- Esc: Clear Copilot suggestions
		vim.keymap.set("n", "<esc>", function()
			if not require("copilot-lsp.nes").clear() then
				-- Fallback to default escape behavior
				return "<esc>"
			end
		end, { desc = "Clear Copilot suggestion", expr = true })
	end,
	config = function()
		require("copilot-lsp").setup({
			nes = {
				move_count_threshold = 3, -- Clear suggestions after 3 cursor movements
			},
		})
	end,
}
