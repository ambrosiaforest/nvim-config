local M = {}

local clang_style = "{BasedOnStyle: LLVM, IndentWidth: 4, TabWidth: 4, UseTab: Never}"

-- Use the project's .clang-format if there is one, else the inline style above
local function clang_format(bufname)
    local found = vim.fs.find({ ".clang-format", "_clang-format" }, {
        path = vim.fs.dirname(bufname),
        upward = true,
    })[1]
    return {
        "clang-format",
        "--style=" .. (found and "file" or clang_style),
        "--assume-filename=" .. bufname,
    }
end

local function prettier(bufname)
    return { "prettier", "--stdin-filepath", bufname }
end

local function rustfmt(bufname)
    return { "rustfmt", "--edition", "2021", "--emit", "stdout" }
end

local function shfmt(bufname)
    return { "shfmt", "-i", "4", "--filename", bufname }
end

-- filetype -> function(bufname) returning a command list (stdin -> stdout)
M.formatters = {
    lua = function()
        return { "stylua", "-" }
    end,
    c = clang_format,
    cpp = clang_format,
    rust = rustfmt,
    sh = shfmt,
    bash = shfmt,
    javascript = prettier,
    typescript = prettier,
    typescriptreact = prettier,
    json = prettier,
}

local function lsp_format(bufnr)
    for _, cl in ipairs(vim.lsp.get_clients({ bufnr = bufnr })) do
        if cl:supports_method("textDocument/formatting") then
            vim.lsp.buf.format({ bufnr = bufnr, async = false })
            return
        end
    end
end

vim.api.nvim_create_autocmd("BufWritePre", {
    callback = function(args)
        local bufnr = args.buf
        local make_cmd = M.formatters[vim.bo[bufnr].filetype]
        if not make_cmd then
            return lsp_format(bufnr)
        end

        local cmd = make_cmd(vim.api.nvim_buf_get_name(bufnr))
        if vim.fn.executable(cmd[1]) ~= 1 then
            return lsp_format(bufnr)
        end

        local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)
        local output = vim.fn.system(cmd, table.concat(lines, "\n"))
        if vim.v.shell_error ~= 0 then
            return
        end

        local formatted = vim.split(output, "\n", { plain = true })
        if formatted[#formatted] == "" then
            table.remove(formatted)
        end
        if vim.deep_equal(formatted, lines) then
            return
        end

        local view = vim.fn.winsaveview() -- keep cursor/scroll position
        vim.api.nvim_buf_set_lines(bufnr, 0, -1, false, formatted)
        vim.fn.winrestview(view)
    end,
})

return M
