-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
-- ========== Python: esegui file / selezione in terminale ==========
local map = vim.keymap.set

-- Apri un terminale in split orizzontale
map("n", "<leader>t", function()
  vim.cmd("split | terminal")
  vim.cmd("startinsert")
end, { desc = "Open terminal" })

-- Esegui l'intero file Python nel terminale
map("n", "<leader>r", function()
  -- salva il file
  vim.cmd("w")
  -- apri terminale in split
  vim.cmd("split | terminal")
  vim.cmd("startinsert")
  -- esegui python sul file corrente
  local filename = vim.fn.expand("%")
  vim.api.nvim_chan_send(vim.b.terminal_job_id, 'python "' .. filename .. '"\n')
end, { desc = "Run current Python file" })

-- Funzione per eseguire solo la selezione visuale come script Python
local function run_visual_selection_python()
  local _, ls, cs = unpack(vim.fn.getpos("'<"))
  local _, le, ce = unpack(vim.fn.getpos("'>"))
  local lines = vim.api.nvim_buf_get_lines(0, ls - 1, le, false)
  if #lines == 0 then
    return
  end

  -- taglia le colonne nella prima/ultima riga
  lines[1] = string.sub(lines[1], cs, #lines[1])
  lines[#lines] = string.sub(lines[#lines], 1, ce)

  -- scrivi su file temporaneo
  local tmpfile = vim.fn.stdpath("cache") .. "/nvim_visual.py"
  vim.fn.writefile(lines, tmpfile)

  -- apri terminale e lancia python tmpfile
  vim.cmd("split | terminal")
  vim.cmd("startinsert")
  vim.api.nvim_chan_send(vim.b.terminal_job_id, 'python "' .. tmpfile .. '"\n')
end

map("v", "<leader>r", run_visual_selection_python, { desc = "Run visual Python selection" })

vim.keymap.set("n", "<leader>ch", ":help kal-cheatsheet<CR>", { desc = "Apri cheatsheet Neovim" })

local map = vim.keymap.set

map("n", "<leader>a", function()
  if vim.b.completion == false then
    vim.b.completion = nil -- riattiva
    vim.notify("Completion: ON", vim.log.levels.INFO)
  else
    vim.b.completion = false -- disattiva
    vim.notify("Completion: OFF", vim.log.levels.WARN)
  end
end, { desc = "Toggle completion (blink.cmp)" })
