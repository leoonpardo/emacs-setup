-- neo-tree cpp open
vim.api.nvim_create_user_command("OpenNeoTree", function()
  local cmd = "/home/manuel/Documents/cppApps/xtree/neoTree"
  vim.fn.setreg('+', vim.fn.expand('%:p:h'))
  vim.fn.jobstart(cmd, {
    stdout_buffered = true,
    on_stdout = function(_, data)
      if data then
        print(table.concat(data, "\n"))
      end
    end,
    on_stderr = function(_, data)
      if data then
        print("Error:", table.concat(data, "\n"))
      end
    end,
  })
end, {})
    
vim.keymap.set("v", "x", function()
  vim.cmd("OpenNeoTree")
end, { noremap = true, silent = true })
