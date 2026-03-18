local core   = require "core"
local keymap = require "core.keymap"
local config = require "core.config"
local style  = require "core.style"

core.reload_module("colors.synthwave")

-- plugin_modal
require "plugins.modal.defaults.modal_hx"
-- config.plugins.modal = false

-- plugin_lsp
local lspconfig = require "plugins.lsp.config"

lspconfig.tsserver.setup {
    language = {
        { id = "javascript",      pattern = "%.[cm]?js$"  },
        { id = "javascriptreact", pattern = "%.jsx$"      },
        { id = "typescript",      pattern = "%.[cm]?ts$"  },
        { id = "typescriptreact", pattern = "%.tsx$"      },
    },
    file_patterns = { "%.jsx?$", "%.[cm]js$", "%.tsx?$", "%.[cm]ts$" },
}

-- lspconfig.rust_analyzer.setup()


--
config.indent_size = 4
config.tab_type    = "soft" -- spaces, hard = tab

config.borderless  = false
config.transitions = false


--
-- DATADIR             : installed directory
-- USERDIR             : user config directory
-- style.font          : user interface
-- style.big_font      : big text in welcome screen
-- style.icon_font     : icons
-- style.icon_big_font : toolbar icons
-- style.code_font     : code



-- can't get the font size to stay the same across device lol, so you do you
-- style.font = renderer.font.load(DATADIR .. "/fonts/FiraSans-Regular.ttf", 14 * SCALE)
-- style.code_font = renderer.font.load(DATADIR .. "/fonts/JetBrainsMono-Regular.ttf", 16 * SCALE)

config.ignore_files = {
  -- folders
    "^%.svn/",        "^%.git/",   "^%.hg/",        "^CVS/", "^%.Trash/", "^%.Trash%-.*/",
    "^node_modules/", "^%.cache/", "^__pycache__/",
    -- files
    "%.pyc$",         "%.pyo$",       "%.exe$",        "%.dll$",   "%.obj$", "%.o$",
    "%.a$",           "%.lib$",       "%.so$",         "%.dylib$", "%.ncb$", "%.sdf$",
    "%.suo$",         "%.pdb$",       "%.idb$",        "%.class$", "%.psd$", "%.db$",
    "^desktop%.ini$", "^%.DS_Store$", "^%.directory$",
}
