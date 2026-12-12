-- Write and quit
vim.keymap.set("n", "<leader>w", ":w<cr>", { silent = true })
vim.keymap.set("n", "<leader>q", ":q<cr>", { silent = true })

-- Redo
vim.keymap.set("n", "U", "<c-r>", { silent = true })

-- Move between windows with Ctrl + h/j/k/l
vim.keymap.set("n", "<C-h>", "<C-w>h", opts)
vim.keymap.set("n", "<C-j>", "<C-w>j", opts)
vim.keymap.set("n", "<C-k>", "<C-w>k", opts)
vim.keymap.set("n", "<C-l>", "<C-w>l", opts)

-- Move between buffers
vim.keymap.set("n", "<S-l>", "<cmd>bnext<CR>", opts)
vim.keymap.set("n", "<S-h>", "<cmd>bprevious<CR>", opts)

-- Close current buffer
vim.keymap.set("n", "<leader>bd", "<cmd>bdelete<CR>", opts)

-- Resize windows with Ctrl + arrows
vim.keymap.set("n", "<C-Up>", "<cmd>resize +2<CR>", opts)
vim.keymap.set("n", "<C-Down>", "<cmd>resize -2<CR>", opts)
vim.keymap.set("n", "<C-Left>", "<cmd>vertical resize -2<CR>", opts)
vim.keymap.set("n", "<C-Right>", "<cmd>vertical resize +2<CR>", opts)


local pairs_map = {
    ["("] = ")",
    ["["] = "]",
    ["{"] = "}",
}

-- Opening brackets insert the pair and put the cursor between
for open, close in pairs(pairs_map) do
    vim.keymap.set("i", open, open .. close .. "<Left>", { silent = true })
    -- Typing the closer when it's already next to the cursor just moves over it
    vim.keymap.set("i", close, function()
        local col = vim.fn.col(".")
        local next_char = vim.api.nvim_get_current_line():sub(col, col)
        return next_char == close and "<Right>" or close
    end, { expr = true, silent = true })
end

-- Quotes: skip over if already there, otherwise insert a pair
for _, quote in ipairs({ '"', "'", "`" }) do
    vim.keymap.set("i", quote, function()
        local col = vim.fn.col(".")
        local line = vim.api.nvim_get_current_line()
        local prev_char = line:sub(col - 1, col - 1)
        local next_char = line:sub(col, col)
        if next_char == quote then
            return "<Right>"
        end
        -- Don't pair after a word character (e.g. the apostrophe in "don't")
        if prev_char:match("[%w_]") then
            return quote
        end
        return quote .. quote .. "<Left>"
    end, { expr = true, silent = true })
end

-- Enter between {} puts the closing brace on its own line
vim.keymap.set("i", "<CR>", function()
    local col = vim.fn.col(".")
    local line = vim.api.nvim_get_current_line()
    local prev_char = line:sub(col - 1, col - 1)
    local next_char = line:sub(col, col)
    if (prev_char == "{" and next_char == "}") or (prev_char == "(" and next_char == ")") or (prev_char == "[" and next_char == "]") then
        return "<CR><Esc>O"
    end
    return "<CR>"
end, { expr = true, silent = true })

-- Backspace between a pair deletes both
vim.keymap.set("i", "<BS>", function()
    local col = vim.fn.col(".")
    local line = vim.api.nvim_get_current_line()
    local pair = line:sub(col - 1, col)
    local all_pairs = { ["()"] = true, ["[]"] = true, ["{}"] = true, ['""'] = true, ["''"] = true, ["``"] = true }
    return all_pairs[pair] and "<BS><Del>" or "<BS>"
end, { expr = true, silent = true })
