require("config.lazy")
require("lazy").setup({
  {"nvim-treesitter/nvim-treesitter", branch = 'master', lazy = false, build = ":TSUpdate"}
})

local parsers = require("nvim-treesitter.parsers").get_parser_configs()
parsers.ca65 = {
  install_info = {
    url = "https://github.com/babasbot/tree-sitter-ca65",
    files = { "src/parser.c" },
    branch = "main",
  },
  filetype = "asm",
  maintainers = { "@babasbot" },
}

vim.filetype.add({
  extension = {
    asm = "asm",
    s   = "asm",
    a65 = "asm",
    s65 = "asm",
    inc = "asm",   -- jeśli chcesz include’y traktować jak asm
  },
})

local harpoon = require('harpoon')
harpoon:setup({})

-- basic telescope configuration
local conf = require("telescope.config").values
local function toggle_telescope(harpoon_files)
    local file_paths = {}
    for _, item in ipairs(harpoon_files.items) do
        table.insert(file_paths, item.value)
    end

    require("telescope.pickers").new({}, {
        prompt_title = "Harpoon",
        finder = require("telescope.finders").new_table({
            results = file_paths,
        }),
        previewer = conf.file_previewer({}),
        sorter = conf.generic_sorter({}),
    }):find()
end

vim.keymap.set("n", "<C-e>", function() toggle_telescope(harpoon:list()) end,
    { desc = "Open harpoon window" })
