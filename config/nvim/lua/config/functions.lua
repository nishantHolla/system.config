function GetGitRoot()
    local cwd = vim.fn.getcwd()
    local root = vim.fn.system("git -C " .. vim.fn.shellescape(cwd) .. " rev-parse --show-toplevel")

    if vim.v.shell_error ~= 0 then
        return nil -- Not inside a git repository
    end

    return vim.trim(root)
end
