local map = vim.keymap.set

-- Window navigation
map("n", "<C-h>", "<C-w>h")
map("n", "<C-j>", "<C-w>j")
map("n", "<C-k>", "<C-w>k")
map("n", "<C-l>", "<C-w>l")

-- Window splits
map("n", "<leader>sv", "<C-w>v", { desc = "Split vertical" })
map("n", "<leader>sh", "<C-w>s", { desc = "Split horizontal" })
map("n", "<leader>sc", "<C-w>c", { desc = "Close split" })

-- Move selected lines up/down
map("v", "J", ":m '>+1<CR>gv=gv")
map("v", "K", ":m '<-2<CR>gv=gv")

-- Keep cursor centred when jumping
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")

-- Paste over selection without yanking the replaced text
map("x", "<leader>p", [["_dP]], { desc = "Paste without yanking" })

-- Delete without yanking
map({ "n", "v" }, "<leader>d", [["_d]], { desc = "Delete without yanking" })

-- Quick save/quit
map("n", "<leader>w", "<cmd>w<CR>", { desc = "Save" })
map("n", "<leader>q", "<cmd>q<CR>", { desc = "Quit" })

-- Reload the config. Refuses while buffers are unsaved.
map("n", "ZR", "<cmd>restart<CR>", { desc = "Restart Neovim" })

-- Copy file references to paste into a coding agent
local function reference()
  local file = vim.api.nvim_buf_get_name(0)
  if file == "" or vim.bo.buftype ~= "" then
    vim.notify("No file to reference", vim.log.levels.WARN)
    return
  end
  local path = vim.fs.relpath(vim.fs.root(0, ".git") or vim.fn.getcwd(), file) or file
  local first, last = vim.fn.line("v"), vim.fn.line(".")
  if first > last then first, last = last, first end
  local ref = path .. "#L" .. first
  if last > first then ref = ref .. "-L" .. last end
  return ref, first, last
end

local function copy(text, ref)
  vim.fn.setreg("+", text)
  vim.notify("Copied " .. ref)
end

map({ "n", "x" }, "<leader>yf", function()
  local ref = reference()
  if ref then copy(ref, ref) end
end, { desc = "Copy file:line reference" })

map("x", "<leader>yc", function()
  local ref, first, last = reference()
  if not ref then return end
  local lines = vim.api.nvim_buf_get_lines(0, first - 1, last, false)
  -- The fence has to be longer than any run of backticks inside it
  local fence = "```"
  for ticks in table.concat(lines, "\n"):gmatch("`+") do
    if #ticks >= #fence then fence = ticks .. "`" end
  end
  table.insert(lines, 1, ref .. "\n" .. fence .. vim.bo.filetype)
  table.insert(lines, fence)
  copy(table.concat(lines, "\n") .. "\n", ref)
end, { desc = "Copy selection as code block" })
