local present, alpha = pcall(require, "alpha")

if not present then
   return
end

local logo = {
   "███╗   ███╗███████╗ ██████╗ ██╗    ██╗██╗   ██╗██╗███╗   ███╗",
   "████╗ ████║██╔════╝██╔═══██╗██║    ██║██║   ██║██║████╗ ████║",
   "██╔████╔██║█████╗  ██║   ██║██║ █╗ ██║██║   ██║██║██╔████╔██║",
   "██║╚██╔╝██║██╔══╝  ██║   ██║██║███╗██║╚██╗ ██╔╝██║██║╚██╔╝██║",
   "██║ ╚═╝ ██║███████╗╚██████╔╝╚███╔███╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║",
   "╚═╝     ╚═╝╚══════╝ ╚═════╝  ╚══╝╚══╝   ╚═══╝  ╚═╝╚═╝     ╚═╝",
}

local logo_width = 0
for _, line in ipairs(logo) do
   logo_width = math.max(logo_width, vim.fn.strdisplaywidth(line))
end

local subtitle = "N E O V I M"
local subtitle_padding = math.floor((logo_width - vim.fn.strdisplaywidth(subtitle)) / 2)
local header_lines = { "", "" }
vim.list_extend(header_lines, logo)
vim.list_extend(header_lines, {
   "",
   string.rep(" ", subtitle_padding) .. subtitle,
   "",
   "",
})

local header = {
    type = "text",
    val = header_lines,
    opts = {
        position = "center",
        hl = "AlphaHeader"
    }
}

local plugin_root = vim.fn.stdpath('data') .. '/site/pack/packer/start'
local plugins = #vim.fn.globpath(plugin_root, '*', false, true)
local date = os.date('%a %d %b')

local plugin_count = {
    type = "text",
    -- val = "└─   " .. plugins .. " plugins in total ─┘",
    val = {
   "└─ plugins: " .. plugins .. " ─┘",
   "",
   "",
   "",
    },
    opts = {
        position = "center",
        hl = "AlphaHeader",
    }
}

local heading = {
    type = "text",
    -- val = "┌─   Today is " .. date .. " ─┐",
    val = { "",
   "┌─ Today: " .. date .. " ─┐",
    },
    opts = {
        position = "center",
        hl = "AlphaHeader",
    }
}

local footer = {
    type = "text",
    val = "~ Indeed Harship will be with ease ~",
    opts = {
        position = "center",
        hl = "AlphaFooter",
    }
}

local function button(sc, txt, keybind)
    local sc_ = sc:gsub("%s", ""):gsub("SPC", "<leader>")

    local opts = {
        position = "center",
        text = txt,
        shortcut = sc,
        cursor = 5,
        width = 24,
        align_shortcut = "right",
        hl_shortcut = "AlphaHeader",
        hl = "AlphaHeader",
    }
    if keybind then
        opts.keymap = {"n", sc_, keybind, {noremap = true, silent = true}}
    end

    return {
        type = "button",
        val = txt,
        on_press = function()
            local key = vim.api.nvim_replace_termcodes(sc_, true, false, true)
            vim.api.nvim_feedkeys(key, "normal", false)
        end,
        opts = opts,
    }
end

local buttons = {
    type = "group",
    val = {
    -- button( "LDR h", "   Recents" , ":Telescope oldfiles<CR>"),
    -- button( "LDR y", "   Explore" , ":Telescope file_browser<CR>"),
    -- button( "LDR /", "   Ripgrep" , ":Telescope live_grep<CR>"),
    button( "f", "Find file", ":cd $HOME/ | Telescope find_files<CR>"),
    button( "r", "Recent files", ":Telescope oldfiles<CR>"),
    button( "w", "Find word", ":Telescope live_grep<CR>"),
    -- button( "b", "    Buffers" , ":Telescope buffers<CR>"),
    -- button( "MRK V", "   Options" , ":execute 'normal! `V'<CR>"),
    -- button( "MRK P", "   Plugins" , ":execute 'normal! `P'<CR>"),
    },
    opts = {
        spacing = 1,
    }
}

local section = {
    header = header,
    buttons = buttons,
    plugin_count = plugin_count,
    heading = heading,
    footer = footer
}

local opts = {
    layout = {
        {type = "padding", val = 1},
        section.header,
        {type = "padding", val = 1},
        section.heading,
        section.plugin_count,
        {type = "padding", val = 1},
        -- section.top_bar,
        section.buttons,
        -- section.bot_bar,
        {type = "padding", val = 1},
        section.footer,
    },
    opts = {
        margin = 5
    },
}
alpha.setup(opts)
