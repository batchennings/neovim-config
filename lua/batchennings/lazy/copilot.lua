return {
    "github/copilot.vim",
    dependencies = {},
    init = function()
        -- copilot.vim defaults to launching the language server through
        -- `npx @github/copilot-language-server`. Setting this to an empty
        -- string makes it use the copy bundled with the plugin instead,
        -- which avoids a network/npm cache round-trip on every start.
        vim.g.copilot_npx_command = ""

        -- Enable suggestions in the CopilotChat buffer.
        vim.g.copilot_filetypes = {
            ["copilot-chat"] = true,
        }
    end,
}

