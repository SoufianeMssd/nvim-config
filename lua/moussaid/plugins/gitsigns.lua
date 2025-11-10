return {
  "lewis6991/gitsigns.nvim",
  event = { "BufReadPre", "BufNewFile" },
  config = function()
    require("gitsigns").setup({})
    -- set keymaps
    local keymap = vim.keymap -- for conciseness

    keymap.set("n", "gsb", "<cmd>Gitsigns blame_line<CR>", { desc = "Show git blame line" })
    keymap.set("n", "gsn", "<cmd>Gitsigns next_hunk<CR>", { desc = "Go to next hunk(git block change)" })
    keymap.set("n", "gsp", "<cmd>Gitsigns prev_hunk<CR>", { desc = "Go to previous hunk" })
    keymap.set("n", "gsr", "<cmd>Gitsigns reset_hunk<CR>", { desc = "Reset hunk" })
    keymap.set("n", "<leader>gsr", "<cmd>Gitsigns reset_buffer<CR>", { desc = "Reset buffer" })
    keymap.set("n", "<leader>gsp", "<cmd>Gitsigns preview_hunk<CR>", { desc = "Preview hunk" })
  end,
}
