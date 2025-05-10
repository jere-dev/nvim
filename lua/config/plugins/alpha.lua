return {
    "goolord/alpha-nvim",
    dependencies = {
        "nvim-tree/nvim-web-devicons",
    },

    config = function()
        local alpha = require("alpha")
        local dashboard = require("alpha.themes.dashboard")

        dashboard.section.header.val = {
            [[⠇ ⡆⣿⣆⠱⣝⡵⣝⢅⠙⣿⢕⢕⢕⢕⢝⣥⢒⠅⣿⣿⣿⡿⣳⣌⠪⡪⣡⢑⢝⣇ ⠸]],
            [[⠇ ⡆⣿⣿⣦⠹⣳⣳⣕⢅⠈⢗⢕⢕⢕⢕⢕⢈⢆⠟⠋⠉⠁⠉⠉⠁⠈⠼⢐⢕⢽ ⠸]],
            [[⠇ ⡗⢰⣶⣶⣦⣝⢝⢕⢕⠅⡆⢕⢕⢕⢕⢕⣴⠏⣠⡶⠛⡉⡉⡛⢶⣦⡀⠐⣕⢕ ⠸]],
            [[⠇ ⡝⡄⢻⢟⣿⣿⣷⣕⣕⣅⣿⣔⣕⣵⣵⣿⣿⢠⣿⢠⣮⡈⣌⠨⠅⠹⣷⡀⢱⢕ ⠸]],
            [[⠇ ⡝⡵⠟⠈⢀⣀⣀⡀⠉⢿⣿⣿⣿⣿⣿⣿⣿⣼⣿⢈⡋⠴⢿⡟⣡⡇⣿⡇⡀⢕ ⠸]],
            [[⠇ ⡝⠁⣠⣾⠟⡉⡉⡉⠻⣦⣻⣿⣿⣿⣿⣿⣿⣿⣿⣧⠸⣿⣦⣥⣿⡇⡿⣰⢗⢄ ⠸]],
            [[⠇ ⠁⢰⣿⡏⣴⣌⠈⣌⠡⠈⢻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣬⣉⣉⣁⣄⢖⢕⢕⢕ ⠸]],
            [[⠇ ⡀⢻⣿⡇⢙⠁⠴⢿⡟⣡⡆⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⣵⣵⣿ ⠸]],
            [[⠇ ⡻⣄⣻⣿⣌⠘⢿⣷⣥⣿⠇⣿⣿⣿⣿⣿⣿⠛⠻⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿ ⠸]],
            [[⠇ ⣷⢄⠻⣿⣟⠿⠦⠍⠉⣡⣾⣿⣿⣿⣿⣿⣿⢸⣿⣦⠙⣿⣿⣿⣿⣿⣿⣿⣿⠟ ⠸]],
            [[⠇ ⡕⡑⣑⣈⣻⢗⢟⢞⢝⣻⣿⣿⣿⣿⣿⣿⣿⠸⣿⠿⠃⣿⣿⣿⣿⣿⣿⡿⠁⣠ ⠸]],
            [[⠇ ⡝⡵⡈⢟⢕⢕⢕⢕⣵⣿⣿⣿⣿⣿⣿⣿⣿⣿⣶⣶⣿⣿⣿⣿⣿⠿⠋⣀⣈⠙ ⠸]],
            -- [[                                                                       ]],
            -- [[                                                                       ]],
            -- [[                                        jkelw                               ]],
            -- [[                                                                       ]],
            -- [[                                                                     ]],
            -- [[       ████ ██████           █████      ██                     ]],
            -- [[      ███████████             █████                             ]],
            -- [[      █████████ ███████████████████ ███   ███████████   ]],
            -- [[     █████████  ███    █████████████ █████ ██████████████   ]],
            -- [[    █████████ ██████████ █████████ █████ █████ ████ █████   ]],
            -- [[  ███████████ ███    ███ █████████ █████ █████ ████ █████  ]],
            -- [[ ██████  █████████████████████ ████ █████ █████ ████ ██████ ]],
            -- [[                                                                       ]],
            -- [[                                                                       ]],
            -- [[                                                                       ]],
        }

        dashboard.section.buttons.val = {
            dashboard.button("n", "   New file", ":ene <BAR> startinsert <CR>"),
            dashboard.button("f", "󰮗   Find file", ":cd $HOME | Telescope find_files<CR>"),
            dashboard.button("e", "   File Explorer", ":cd $HOME | Neotree<CR>"),
            dashboard.button("r", "   Recent", ":Telescope oldfiles<CR>"),
            dashboard.button("c", "   Configuration", ":e C:/Users/jerem/AppData/Local/nvim/<CR>"),
            dashboard.button("R", "󱘞   Ripgrep", ":Telescope live_grep<CR>"),
            dashboard.button("q", "󰗼   Quit", ":qa<CR>"),
        }

        alpha.setup(dashboard.opts)
    end,
}
