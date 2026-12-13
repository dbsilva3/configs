vim.g.mapleader = " "

vim.api.nvim_set_hl(0, "Normal", { bg = "none" })

vim.o.mouse = "a" 
vim.o.number = true
vim.o.relativenumber = true
vim.o.signcolumn = "yes"
vim.o.shiftwidth = 4
vim.o.tabstop = 4
vim.o.softtabstop = 4
vim.o.undofile = true
vim.o.autoread = true
vim.o.laststatus = 3
vim.o.termguicolors = true
vim.o.smartindent = true
vim.o.expandtab = true       
vim.o.cursorline = true   
    
vim.keymap.set("n", "<leader>o", ":source<CR>", { silent = true })
vim.keymap.set("n", "<leader>w", ":w<cr>", { silent = true })
vim.keymap.set("n", "<leader>q", ":q<cr>", { silent = true })
vim.keymap.set({ 'n', 'v', 'x' }, '<leader>y', '"+y<CR>')
vim.keymap.set({ 'n', 'v', 'x' }, '<leader>p', '"+p<CR>')

vim.keymap.set('i', '<C-h>', '<Left>')
vim.keymap.set('i', '<C-j>', '<Down>')
vim.keymap.set('i', '<C-k>', '<Up>')
vim.keymap.set('i', '<C-l>', '<Right>')

vim.keymap.set("n", "<leader>e", ":Lexplore<cr>", { silent = true })
vim.g.netrw_banner = 0
vim.g.netrw_winsize = 25
vim.g.netrw_liststyle = 3

vim.keymap.set("n", "<Esc>", ":nohlsearch<CR>")

vim.keymap.set("n", "<leader>e", function()
    if vim.t.netrw_lexbufnr and vim.fn.bufwinnr(vim.t.netrw_lexbufnr) > 0 then
        vim.cmd("Lexplore")
    else
    local dir = vim.fn.expand("%:p:h")
        if vim.fn.isdirectory(dir) == 0 then
            dir = "."
        end
        vim.cmd("Lexplore " .. vim.fn.fnameescape(dir))
    end
end)

vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight yanked text",
  callback = function()
    vim.hl.hl_op({ timeout = 200 })
  end,
})

vim.keymap.set("n", "<leader>t", "<cmd>botright split | resize 10 | terminal<CR>")
vim.keymap.set("t", "<C-[><C-[>", "<C-\\><C-n>")


