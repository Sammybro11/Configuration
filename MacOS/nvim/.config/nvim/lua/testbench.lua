vim.opt.rtp:prepend(vim.fn.expand("~/Work/Random/rexboard.nvim"))
vim.cmd("runtime plugin/rexboard.lua")

require("rexboard").setup({
    binary = "rexboard",
    timeout_ms = 150000,
    max_functions = 8,
})
