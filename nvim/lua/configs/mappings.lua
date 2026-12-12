vim.g.mapleader = " "
vim.g.maplocalleader = " "

function Map(mode, lhs, rhs, opts)
    opts = vim.tbl_deep_extend("force", {
        noremap = true,
        silent = true,
    }, opts or {})
    vim.keymap.set(mode, lhs, rhs, opts)
end

--------------------------------------------------
-- Normal mode utilities
--------------------------------------------------
Map("i", "jk", "<ESC>", { desc = "Exit insert mode" })
Map("n", ";", ":", { noremap = true, desc = "Enter command mode" })
Map("n", "<leader>rr", ":restart<CR>", { desc = "Restart Neovim" })
Map("n", "<C-s>", ":wa<CR>", { desc = "Save all buffers" })
Map("n", "<leader>e", ":Oil<CR>", { desc = "Open Oil file explorer" })
Map("n", "<leader>q", ":q!<CR>", { desc = "Quit without saving" })
Map("n", "<leader>mm", "ggVG", { desc = "Select all text" })

Map("n", "<leader>bc", ":bd!<CR>", { desc = "Close buffer" })
Map("n", "<leader>ba", ":%bd!<CR>", { desc = "Close all buffers" })
Map("n", "<leader>bs", ":bp | bd #<CR>", { desc = "Close split" })

Map("n", "<leader>chx", function()
    vim.cmd("terminal sudo chmod +x " .. vim.fn.shellescape(vim.fn.expand("%")))
end, { desc = "Make file executable" })

Map("n", "<leader>chw", function()
    vim.cmd("terminal sudo chmod +w " .. vim.fn.shellescape(vim.fn.expand("%")))
end, { desc = "Make file writable" })

-- floating terminal toggle
Map({ "n", "t" }, "<leader>\\", function()
    vim.cmd([[silent! :FloatermToggle]])
end, { desc = "Toggle floating terminal" })

Map({ "t" }, "<leader>[", "<C-\\><C-n>", { desc = "Terminal visual mode" })

Map("t", "<C-j>", function()
    require("floaterm.api").cycle_term_bufs("prev")
end, { desc = "Previous terminal" })

Map("t", "<C-k>", function()
    require("floaterm.api").cycle_term_bufs("next")
end, { desc = "Next terminal" })

-- better movement in wrapped text
Map("n", "j", function()
    return vim.v.count == 0 and "gj" or "j"
end, { expr = true, desc = "Down (wrap-aware)" })

Map("n", "k", function()
    return vim.v.count == 0 and "gk" or "k"
end, { expr = true, desc = "Up (wrap-aware)" })

Map("n", "<ESC>", ":nohlsearch<CR>", { desc = "Clear search highlights" })

Map("n", "n", "nzzzv", { desc = "Next search result (centered)" })
Map("n", "N", "Nzzzv", { desc = "Previous search result (centered)" })
Map("n", "<C-d>", "<C-d>zz", { desc = "Half page down (centered)" })
Map("n", "<C-u>", "<C-u>zz", { desc = "Half page up (centered)" })

--------------------------------------------------
-- Surround visual selections
--------------------------------------------------
Map("v", "<leader>'", "c''<ESC>P", { desc = "Surround with single quotes" })
Map("v", '<leader>"', 'c""<ESC>P', { desc = "Surround with double quotes" })
Map("v", "<leader>`", "c``<ESC>P", { desc = "Surround with single quotes" })
Map("v", "<leader>(", "c()<ESC>P", { desc = "Surround with parentheses" })
Map("v", "<leader>{", "c{}<ESC>P", { desc = "Surround with braces" })
Map("v", "<leader>[", "c[]<ESC>P", { desc = "Surround with brackets" })
Map("v", "<leader><", "c<><ESC>P", { desc = "Surround with angle brackets" })

--------------------------------------------------
-- Buffer navigation
--------------------------------------------------
Map("n", "L", ":bnext<CR>", { desc = "Next buffer" })
Map("n", "H", ":bprevious<CR>", { desc = "Previous buffer" })

--------------------------------------------------
-- Window navigation & resizing
--------------------------------------------------
Map("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
Map("n", "<C-j>", "<C-w>j", { desc = "Move to bottom window" })
Map("n", "<C-k>", "<C-w>k", { desc = "Move to top window" })
Map("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })

Map("n", "<leader>sv", ":vsplit<CR>", { desc = "Split window vertically" })
Map("n", "<leader>sh", ":split<CR>", { desc = "Split window horizontally" })

Map("n", "<C-Up>", ":resize +2<CR>", { desc = "Increase window height" })
Map("n", "<C-Down>", ":resize -2<CR>", { desc = "Decrease window height" })
Map("n", "<C-Left>", ":vertical resize -2<CR>", { desc = "Decrease window width" })
Map("n", "<C-Right>", ":vertical resize +2<CR>", { desc = "Increase window width" })

--------------------------------------------------
-- Move lines / visual selections
--------------------------------------------------
Map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
Map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

Map("v", "<", "<gv", { desc = "Indent left and reselect" })
Map("v", ">", ">gv", { desc = "Indent right and reselect" })
Map("n", "J", "mzJ`z", { desc = "Join lines and keep cursor position" })

--------------------------------------------------
-- Word manipulation
--------------------------------------------------
Map("n", "<leader>wg", [[:%s/\<<C-r><C-w>\>//gI<Left><Left><Left>]], { desc = "Replace word under cursor globally" })
Map("n", "<leader>wl", [[:s/\<<C-r><C-w>\>//g<Left><Left>]], { desc = "Replace word under cursor in line" })
Map("n", "<leader>wp", "bvep", { desc = "Replace word under cursor with clipboard" })
Map("n", "<leader>wr", [[:%s/\<<C-r><C-w>\>.//gI<CR><ESC>]], { desc = "Remove word under cursor globally" })
Map("n", "<leader>wd", [[:s/\<<C-r><C-w>\>.//gI<CR><ESC>]], { desc = "Remove word under cursor in line" })

--------------------------------------------------
-- Path, diagnostics, whitespace, comments
--------------------------------------------------
Map("n", "<leader>fp", function()
    local path = vim.fn.expand("%:p")
    vim.fn.setreg("+", path)
    print("file:", path)
end, { desc = "Copy full file path to clipboard" })

Map("n", "<leader>td", function()
    vim.diagnostic.enable(not vim.diagnostic.is_enabled())
end, { desc = "Toggle diagnostics" })

Map("n", "<leader>rt", function()
    local cursor_pos = vim.api.nvim_win_get_cursor(0)
    local original_line_count = vim.fn.line("$")
    vim.cmd([[
    let save_search = @/
    %s/\s\+$//e
    let @/ = save_search
  ]])
    vim.cmd("nohlsearch")
    vim.api.nvim_win_set_cursor(0, cursor_pos)
    local new_line_count = vim.fn.line("$")
    if new_line_count == original_line_count then
        print("No trailing whitespace found")
    else
        print("Trailing whitespaces removed")
    end
end, { desc = "Remove trailing whitespace" })

Map("n", "<leader>rc", function()
    local ft = vim.bo.filetype
    local cursor_pos = vim.api.nvim_win_get_cursor(0)
    local patterns = {
        lua = "--.*/",
        c = "\\/\\/.*/",
        c3 = "\\/\\/.*/",
        cpp = "\\/\\/.*/",
        make = "\\#.*/",
        json = "\\/\\/.*/",
        jsonc = "\\/\\/.*/",
    }
    local pattern = patterns[ft]
    if not pattern then
        print("No comment pattern defined for filetype: " .. ft)
        return
    end
    vim.cmd("%s/" .. pattern)
    vim.cmd("g/^\\s*$/d")
    pcall(vim.api.nvim_win_set_cursor, 0, cursor_pos)
    vim.cmd("nohlsearch")
end, { desc = "Remove all comments" })

--------------------------------------------------
-- Obsidian
--------------------------------------------------
Map("n", "<leader>nn", function()
    vim.cmd("Obsidian workspace")
    vim.defer_fn(function()
        vim.cmd("Obsidian new")
    end, 500)
end, { desc = "New Obsidian note" })

Map("n", "<leader>nf", "<cmd>Obsidian quick_switch<cr>", { desc = "Find note" })
Map("n", "<leader>ns", "<cmd>Obsidian search<cr>", { desc = "Search notes" })
Map("n", "<leader>nt", "<cmd>Obsidian today<cr>", { desc = "Today's daily note" })
Map("n", "<leader>nw", "<cmd>Obsidian workspace<cr>", { desc = "Switch workspace" })

--------------------------------------------------
-- Fzf-lua
--------------------------------------------------
Map("n", "<leader>fh", function()
    require("fzf-lua").help_tags()
end, { desc = "FZF Help Tags" })
Map("n", "<leader>'", function()
    require("fzf-lua").live_grep()
end, { desc = "FZF grep" })
Map("n", "<leader>xx", function()
    require("fzf-lua").diagnostics_document()
end, { desc = "FZF Document Diagnostics" })
Map("n", "<leader>xX", function()
    require("fzf-lua").diagnostics_workspace()
end, { desc = "FZF Workspace Diagnostics" })

--------------------------------------------------
-- Gitsigns
--------------------------------------------------
Map("n", "]h", function()
    require("gitsigns").nav_hunk("next")
end, { desc = "Next git hunk" })
Map("n", "[h", function()
    require("gitsigns").nav_hunk("prev")
end, { desc = "Previous git hunk" })
Map("n", "<leader>cs", function()
    require("gitsigns").stage_hunk()
end, { desc = "Stage hunk" })
Map("n", "<leader>cr", function()
    require("gitsigns").reset_hunk()
end, { desc = "Reset hunk" })
Map("n", "<leader>cp", function()
    require("gitsigns").preview_hunk()
end, { desc = "Preview hunk" })
Map("n", "<leader>cb", function()
    require("gitsigns").blame_line({ full = true })
end, { desc = "Blame line" })
Map("n", "<leader>cB", function()
    require("gitsigns").toggle_current_line_blame()
end, { desc = "Toggle inline blame" })
Map("n", "<leader>cd", function()
    require("gitsigns").diffthis()
end, { desc = "Diff this" })

--------------------------------------------------
-- Diagnostics
--------------------------------------------------
Map("n", "gL", function()
    vim.diagnostic.setloclist({ open = true })
end, { desc = "Open diagnostic list" })
Map("n", "gl", vim.diagnostic.open_float, { desc = "Show line diagnostics" })

--------------------------------------------------
-- Misc plugins
--------------------------------------------------
Map("n", "<leader>cc", ":CccPick<CR>", { desc = "Color picker" })
Map("n", "<leader>?", function()
    require("which-key").show({ global = false })
end, { desc = "Show which-key" })

Map("n", "<leader>i", "^", { desc = "Go to beginning of line" })
Map("n", "<leader>o", "$", { desc = "Go to end of line" })

Map("n", "<leader><leader>", function() require('fff').find_files() end, { desc = 'FFFind files' })

Map("n", "<leader>G", function() require('fff').live_grep() end, { desc = 'FFF live grep' })

Map("n", "<leader>W", function() require('fff').live_grep_under_cursor() end,
    { desc = 'FFF live grep under curosr' })

Map("n", "<leader>fs", function() require('fff').scan_files() end,
    { desc = 'FFF scan files' })

Map("n", "<leader>ff", function() require('fff').find_files_in_dir() end,
    { desc = 'FFFind files in dir' })

-- require('fff').change_indexing_directory(new_path) -- change root
-- -- Programmatic search (no UI). Useful for plugin integrations.
-- require('fff').file_search(query, opts)            -- fuzzy search files / dirs / mixed
-- require('fff').content_search(query, opts)         -- programmatic grep

--------------------------------------------------
-- Snacks Pickers & Explorer
--------------------------------------------------
-- Map("n", "<leader><leader>", function()
-- 	Snacks.picker.smart()
-- end, { desc = "Smart Find Files" })
Map("n", "<leader>;", function()
    Snacks.picker.buffers()
end, { desc = "Buffers" })
Map("n", "<leader>:", function()
    Snacks.picker.command_history()
end, { desc = "Command History" })
Map("n", "<leader>nh", function()
    Snacks.picker.notifications()
end, { desc = "Notification History" })
Map("n", "<leader>se", function()
    Snacks.explorer()
end, { desc = "File Explorer" })

-- find
Map("n", "<leader>sc", function()
    Snacks.picker.files({ cwd = vim.fn.stdpath("config") })
end, { desc = "Config Files" })

Map("n", "<leader>sg", function()
    Snacks.picker.git_files()
end, { desc = "Find Git Files" })

Map("n", "<leader>sp", function()
    Snacks.picker.projects()
end, { desc = "Projects" })

Map("n", "<leader>r<leader>", function()
    Snacks.picker.recent()
end, { desc = "Recent" })

-- git
Map("n", "<leader>gb", function()
    Snacks.picker.git_branches()
end, { desc = "Git Branches" })
Map("n", "<leader>gl", function()
    Snacks.picker.git_log()
end, { desc = "Git Log" })
Map("n", "<leader>gL", function()
    Snacks.picker.git_log_line()
end, { desc = "Git Log Line" })
Map("n", "<leader>gs", function()
    Snacks.picker.git_status()
end, { desc = "Git Status" })
Map("n", "<leader>gS", function()
    Snacks.picker.git_stash()
end, { desc = "Git Stash" })
Map("n", "<leader>gd", function()
    Snacks.picker.git_diff()
end, { desc = "Git Diff (Hunks)" })
Map("n", "<leader>gf", function()
    Snacks.picker.git_log_file()
end, { desc = "Git Log File" })

-- gh
Map("n", "<leader>gi", function()
    Snacks.picker.gh_issue()
end, { desc = "GitHub Issues (open)" })
Map("n", "<leader>gI", function()
    Snacks.picker.gh_issue({ state = "all" })
end, { desc = "GitHub Issues (all)" })
Map("n", "<leader>gp", function()
    Snacks.picker.gh_pr()
end, { desc = "GitHub Pull Requests (open)" })
Map("n", "<leader>gP", function()
    Snacks.picker.gh_pr({ state = "all" })
end, { desc = "GitHub Pull Requests (all)" })

-- search
Map("n", '<leader>s"', function()
    Snacks.picker.registers()
end, { desc = "Registers" })
Map("n", "<leader>s/", function()
    Snacks.picker.search_history()
end, { desc = "Search History" })
Map("n", "<leader>sa", function()
    Snacks.picker.autocmds()
end, { desc = "Autocmds" })

-- flash

Map({ "n", "x", "o" }, "m", function()
    require("flash").jump()
end, { desc = "flash" })

Map({ "n", "x", "o" }, "S", function()
    require("flash").treesitter()
end, { desc = "flash treesitter" })

Map("o", "<C -= >", function()
    require("flash").remote()
end, { desc = "remote flash" })

Map({ "o", "x" }, "<C-+>", function()
    require("flash").treesitter_search()
end, { desc = "treesitter search" })

Map({ "c" }, "<C-c>", function()
    require("flash").toggle()
end, { desc = "toggle flash search" })

-- ouroboros

Map("n", "<leader>p", ":Ouroboros<CR>", { desc = "switch between header/source file" })
Map("n", "<leader>ss", ":vsplit | Ouroboros<CR>", { desc = "vertical split switch between header/source file" })
Map("n", "<leader>sS", ":split | Ouroboros<CR>", { desc = "horizontal split switch between header/source file" })

-- tmux navigator
Map("t", "<c-h>", "<cmd><C-U>TmuxNavigateLeft<cr>", { desc = "tmux navigate left" })
Map("t", "<c-j>", "<cmd><C-U>TmuxNavigateDown<cr>", { desc = "tmux navigate down" })
Map("t", "<c-k>", "<cmd><C-U>TmuxNavigateUp<cr>", { desc = "tmux navigate up" })
Map("t", "<c-l>", "<cmd><C-U>TmuxNavigateRight<cr>", { desc = "tmux navigate right" })
Map("t", "<c-n>", "<cmd><C-U>TmuxNavigatePrevious<cr>", { desc = "tmux navigate previous" })

-- Render Markdown
Map("n", "<leader>mt", ":RenderMarkdown toggle<CR>", { desc = "Toggle md rendering" })
