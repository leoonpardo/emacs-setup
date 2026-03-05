    vim.opt.number = true
vim.opt.relativenumber = true
local input_var1
local input_win_id
local current_line_number
function _G.input_relativo()
    input_var1 = vim.api.nvim_create_buf(false, true)
    current_line_number = vim.api.nvim_win_get_cursor(0)[1]
    local width, height = 30, 1
    local row = vim.o.lines - height - 2  -- casi abajo del todo
    local col = 1                         -- parte izquierda
    
        input_win_id = vim.api.nvim_open_win(input_var1, true, {
        relative = "editor",
        width = width,
        height = height,
        row = row,
        col = col,
        style = "minimal",
        border = "rounded",
    })
    vim.api.nvim_buf_set_option(input_var1, "buftype", "prompt")
    vim.fn.prompt_setprompt(input_var1, "number: ")
    vim.api.nvim_buf_set_keymap(
        input_var1,
        "i",
        "r",
        [[<C-\><C-n>:lua _G.set_select_absolute_line()<CR>]],
        { noremap = true, silent = true}
    )
    vim.api.nvim_buf_set_keymap(
        input_var1,
        "i",
        "w",
        [[<C-\><C-n>:lua _G.set_select_down_line()<CR>]],
        { noremap = true, silent = true}
    )
    vim.api.nvim_buf_set_keymap(
        input_var1,
        "i",
        "e", 
         "-",
        { noremap = true, silent = true}
    )

    vim.api.nvim_buf_set_keymap(
        input_var1,
        "i",
        "<Space>",
        [[<C-\><C-n>:lua _G.set_down_line()<CR>]],
        { noremap = true, silent = true}
    )
    vim.api.nvim_buf_set_keymap(
        input_var1,
        "i",
        "<CR>",
        [[<C-\><C-n>:lua _G.set_up_line()<CR>]],
        { noremap = true, silent = true}
    )
    vim.api.nvim_buf_set_keymap(input_var1,"i","m","8",{ noremap = true, silent = true})
    vim.api.nvim_buf_set_keymap(input_var1,"i","n","7",{ noremap = true, silent = true}) 
    vim.api.nvim_buf_set_keymap(input_var1,"i","b","9",{ noremap = true, silent = true})
    vim.api.nvim_buf_set_keymap(input_var1,"i","u","6",{ noremap = true, silent = true})
    vim.api.nvim_buf_set_keymap(input_var1,"i","p","4",{ noremap = true, silent = true})
    vim.api.nvim_buf_set_keymap(input_var1,"i","o","5",{ noremap = true, silent = true})
    vim.api.nvim_buf_set_keymap(input_var1,"i","h","0",{ noremap = true, silent = true})
    vim.api.nvim_buf_set_keymap(input_var1,"i","j","3",{ noremap = true, silent = true})
    vim.api.nvim_buf_set_keymap(input_var1,"i","k","2",{ noremap = true, silent = true})
    vim.api.nvim_buf_set_keymap(input_var1,"i","l","1",{ noremap = true, silent = true})

    vim.cmd("startinsert")

end
function _G.set_select_absolute_line()
    local line = vim.api.nvim_get_current_line()
    local input = line:gsub("^number:%s*", "")  -- lo que el usuario escribió
    vim.api.nvim_win_close(input_win_id, true)

    -- borra el buffer temporal
    if input_var1 and vim.api.nvim_buf_is_valid(input_var1) then
        vim.api.nvim_buf_delete(input_var1, { force = true })
    end
    local n = tonumber(input)  -- convierte a número
    if n then
        vim.api.nvim_win_set_cursor(0, {n, 0})
    else
        print("⚠️ Entrada inválida: " .. input)
    end
end
function SelectRelativeVisible(down, up)
  vim.cmd("keepjumps normal! " .. up .. "jV" .. down .. "k")
end
-- En modo normal: marcar posición con 'm'
vim.api.nvim_set_keymap('n', 'd', 'mx', { noremap = true, silent = true })

-- En modo normal: seleccionar desde marca 'a' hasta cursor
vim.api.nvim_set_keymap('v', 'd',"<Esc>V`x", { noremap = true, silent = true })

function _G.set_up_line()
    local line = vim.api.nvim_get_current_line()
    local input = line:gsub("^number:%s*", "")  -- lo que el usuario escribió
    vim.api.nvim_win_close(input_win_id, true)

    -- borra el buffer temporal
    if input_var1 and vim.api.nvim_buf_is_valid(input_var1) then
        vim.api.nvim_buf_delete(input_var1, { force = true })
    end
    local n = tonumber(input)  -- convierte a número
    if n then
        -- mueve hacia abajo n líneas
        vim.fn.feedkeys(tostring(n) .. "k", "n")
    else
        print("⚠️ Entrada inválida: " .. input)
    end
end

function _G.set_down_line()
    local line = vim.api.nvim_get_current_line()
    local input = line:gsub("^number:%s*", "")  -- lo que el usuario escribió
    vim.api.nvim_win_close(input_win_id, true)
    if input_var1 and vim.api.nvim_buf_is_valid(input_var1) then
        vim.api.nvim_buf_delete(input_var1, { force = true })
    end
    local n = tonumber(input)  -- convierte a número
    if n then
        -- mueve hacia abajo n líneas
        vim.fn.feedkeys(tostring(n) .. "j", "n")
    else
        print("⚠️ Entrada inválida: " .. input)
    end
end



function _G.set_select_down_line()
    local line = vim.api.nvim_get_current_line()
    local input = line:gsub("^number:%s*", "")  -- lo que el usuario escribió
    vim.api.nvim_win_close(input_win_id, true)
    if input_var1 and vim.api.nvim_buf_is_valid(input_var1) then
        vim.api.nvim_buf_delete(input_var1, { force = true })
    end
    local start_line, end_line = input:match("^(%d+)%-(%d+)$")
    if start_line and end_line then
      start_line = tonumber(start_line)
      end_line = tonumber(end_line)
      end_line_local = start_line + end_line
      SelectRelativeVisible(end_line_local , start_line ) 
    else
      print("Formato inválido. Usa ejemplo: 5-15")
end
end

vim.api.nvim_set_keymap("n", "i", "ma:lua _G.input_relativo()<CR>", { noremap = true, silent = true })
vim.api.nvim_set_keymap("v", "i", "<Esc>ma:lua _G.input_relativo()<CR>", { noremap = true, silent = true })

