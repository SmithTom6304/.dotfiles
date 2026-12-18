vim.lsp.enable('roslyn_ls')
vim.lsp.enable('rust_analyzer')

vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('UserLspKeymaps', { clear = true }),
    callback = function(args)
        local function map(keys, func, desc)
            vim.keymap.set('n', keys, func, { buffer = args.buf, desc = 'LSP: ' .. desc })
        end

        map('gh', vim.lsp.buf.hover, 'Hover documentation')
        map('gd', vim.lsp.buf.definition, 'Go to definition')
        map('gr', vim.lsp.buf.references, 'References')
        map('<leader>rn', vim.lsp.buf.rename, 'Rename')
        map('<leader>ca', vim.lsp.buf.code_action, 'Code action')

        vim.keymap.set('n', '<leader>e', function()
            vim.diagnostic.open_float({ scope = 'line' })
        end, { desc = 'Show line diagnostics' })    
    end,
})
