return {
    {
        "CopilotC-Nvim/CopilotChat.nvim",
        dependencies = {
            { "nvim-lua/plenary.nvim", branch = "master" },
        },
        build = "make tiktoken",
        opts = {
--            model = 'claude-sonnet-5.5',        -- AI model to use
            temperature = 0.1,           -- Lower = focused, higher = creative
            trusted_tools = nil, -- Require approval for all tool calls
            window = {
                layout = 'vertical', -- 'vertical', 'horizontal', 'float'
                width = 0.35, -- 35% of screen width
            },
            auto_insert_mode = true, -- Enter insert mode when opening

            headers = {
                user = '👤 You',
                assistant = '🤖 Copilot',
                tool = '🔧 Tool',
            },

            separator = '━━',
            auto_fold = true, -- Automatically folds non-assistant messages

            mappings = {
                complete = {
                    insert = '<C-n>', -- frees <Tab> for Copilot suggestions
                },
            },
        },
    },
}
