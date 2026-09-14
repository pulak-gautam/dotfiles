local function typst_watch()
  local file = vim.fn.shellescape(vim.fn.expand '%')
  local root = vim.fn.shellescape(vim.fn.systemlist('git -C ' .. vim.fn.shellescape(vim.fn.expand '%:h') .. ' rev-parse --show-toplevel')[1])

  vim.cmd('AsyncRun -mode=term -pos=external ' .. string.format('typst watch --root %s %s', root, file))
end

local function typst_open()
  local file = (vim.fn.expand '%:p'):gsub('%.typ$', '.pdf')
  file = vim.fn.shellescape(file)

  vim.cmd('AsyncRun -mode=term -pos=external ' .. string.format('okular %s', file))
end

vim.keymap.set('n', '<leader>m', typst_watch, {})
vim.keymap.set('n', '<leader>o', typst_open, {})
