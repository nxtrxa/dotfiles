-- Entry point. All real work lives in lua/user/.
if vim.fn.has("nvim-0.12") == 0 then
    vim.notify("This config needs Neovim 0.12 or newer (it uses vim.pack).", vim.log.levels.ERROR)
    return
end

require("user")
