return {
    "nvim-lualine/lualine.nvim",
    config = function()
        local function short_filename()
            local root = vim.fn.getcwd()
            local filepath = vim.fn.expand("%:p")
            local name
            if not filepath:find(root, 1, true) then
                name = vim.fn.expand("%:t")
            else
                local relpath = filepath:sub(#root + 2)
                local parts = vim.split(relpath, "/")
                local len = #parts
                if len > 2 then
                    name = table.concat({ parts[len - 2], parts[len - 1], parts[len] }, "/")
                else
                    name = relpath
                end
            end
            if vim.bo.modified then
                name = name .. " ●"
            end
            return name
        end
        require("lualine").setup({
            options = {
                theme = "OceanicNext",
            },
            sections = {
                lualine_c = {
                    { short_filename },
                },
                lualine_z = {},
            },
        })
    end,
}
