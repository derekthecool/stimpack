return {
    {
        'nvim-neotest/neotest',
        -- Fork at ~/neovim/neotest; branch test/watch-windows merges upstream PRs
        -- #638 + #613 (watch fixes). Drop once merged.
        dev = true,
        dependencies = {
            {
                'derekthecool/neotest-pester',
                -- Development location ~/neovim/neotest-pester/
                dev = true,
            },
            'nvim-neotest/nvim-nio',
            'nvim-lua/plenary.nvim',
            'nvim-treesitter/nvim-treesitter',

            'nvim-neotest/neotest-plenary',
            'nvim-neotest/neotest-python',
            'nsidorenco/neotest-vstest',
            'sidlatau/neotest-dart',
        },
        opts = {
            adapters = {
                ['neotest-plenary'] = {},
                ['neotest-python'] = {},
                ['neotest-vstest'] = {},
                ['neotest-dart'] = {},
                ['neotest-pester'] =
                    ---@type neotest-pester.Config
                    {
                        pwsh_path = require('config.pwsh').exe() or 'pwsh',
                        -- Lua patterns: matching Describe/It names are hidden and excluded from runs
                        exclude_test_patterns = { 'þ' },
                        ---@type PesterConfiguration
                        pester_configuration = {
                            Output = { Verbosity = 'Detailed' },
                        },
                    },
            },
            watch = {
                symbol_queries = {
                    -- No built-in PowerShell query in neotest; maybe PR it (branch feat/watch-powershell-query)
                    powershell = [[ (command (command_name) @symbol) ]],
                },
            },
        },
    },
    { 'nvim-mini/mini.test', version = '*', opts = {} },
    {
        'rafcamlet/nvim-luapad',
        -- To jump to the printed preview window, use ^w w
        keys = {
            {
                '<leader>dV',
                function()
                    require('luapad').toggle()
                end,
                desc = 'Luapad neovim interactive buffer',
            },
        },
        opts = {
            count_limit = 150000,
            error_indicator = true,
            eval_on_move = true,
            error_highlight = 'TSQueryLinterError',
            print_highlight = 'DevIconMotoko',
            split_orientation = 'vertical',
            on_init = function()
                print('Hello from Luapad!')
            end,
            context = {
                the_answer = 42,
                shout = function(str)
                    return (string.upper(str) .. '!')
                end,
            },
        },
    },
}
