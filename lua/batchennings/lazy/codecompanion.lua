return {
    "olimorris/codecompanion.nvim",
    -- v20.0.0 dropped Neovim 0.11 support. This machine runs 0.11.5, so pin
    -- to the last compatible release. Remove this once Neovim is on 0.12+.
    version = "v19.27.0",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-treesitter/nvim-treesitter"
    },
    config = function()
        require("codecompanion").setup({
            adapters = {
                http = {
                    ollama = function()
                        return require("codecompanion.adapters").extend("ollama", {
                            schema = {
                                model = {
                                    default = "llama3.2"
                                }
                            },
                        })
                    end,
                },
            },
            strategies = {
                chat = {
                    adapter = "ollama",
                },
                inline = {
                    adapter = "ollama",
                },
                cmd = {
                    adapter = "ollama",
                }
            }
        })
    end
}
