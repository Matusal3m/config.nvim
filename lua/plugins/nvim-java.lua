return {
    'nvim-java/nvim-java',
    requires = {
        'https://github.com/MunifTanjim/nui.nvim',
        'https://github.com/mfussenegger/nvim-dap',
        'https://github.com/JavaHello/spring-boot.nvim',
    },
    config = function()
        require('java').setup()
        vim.lsp.enable('jdtls')
    end,
}
