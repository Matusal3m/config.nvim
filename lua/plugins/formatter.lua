return {
    "mhartington/formatter.nvim",
    config = function()
        require("formatter").setup({
            logging = false,

            filetype = {
                javascript = {
                    require("formatter.filetypes.javascript").prettier
                },

                javascriptreact = {
                    require("formatter.filetypes.javascript").prettier
                },

                typescript = {
                    require("formatter.filetypes.typescript").prettier
                },

                typescriptreact = {
                    require("formatter.filetypes.typescript").prettier
                },

                json = {
                    require("formatter.filetypes.json").prettier
                },


                ["*"] = {
                    require("formatter.filetypes.any").remove_trailing_whitespace,
                }
            }
        })

        local augroup = vim.api.nvim_create_augroup
        local autocmd = vim.api.nvim_create_autocmd
        augroup("__formatter__", { clear = true })
        autocmd("BufWritePost", {
            group = "__formatter__",
            command = ":FormatWrite",
        })
    end
}
