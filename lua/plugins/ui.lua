local ukiyo_dir = vim.env.NVIM_UKIYO_DIR
local use_ukiyo = ukiyo_dir ~= nil and ukiyo_dir ~= ""

return {
  {
    "b0o/incline.nvim",
    event = "VeryLazy",
    opts = {
      window = { margin = { vertical = 0, horizontal = 1 }, zindex = 10 },
      hide = { cursorline = "smart", only_win = true },
      render = function(props)
        local file = vim.api.nvim_buf_get_name(props.buf)
        if file == "" then return "[No Name]" end
        local root = vim.fs.root(props.buf, ".git")
        local path = root and vim.fs.relpath(root, file) or vim.fn.fnamemodify(file, ":~")
        return { { path, gui = props.focused and "bold" or nil }, vim.bo[props.buf].modified and " [+]" or "" }
      end,
    },
  },
  {
    "karazuri/nvim",
    name = "karazuri",
    lazy = false,
    priority = 1000,
    config = function()
      vim.cmd.colorscheme(use_ukiyo and "ukiyo" or "karazuri-yoru")
    end,
  },
  {
    "gloaming",
    dir = "~/dev/stuff/gloaming",
    lazy = true,
    config = function()
      require("gloaming").setup({ variant = "dawn" }) -- or "rainbow", "entropy"
    end,
  },
  {
    "ukiyo",
    dir = ukiyo_dir,
    enabled = use_ukiyo,
    lazy = true,
    main = "ukiyo",
    opts = { transparent = false },
  },
  {
    "rose-pine/neovim",
    name = "rose-pine",
    lazy = true,
    config = function()
      require("rose-pine").setup({ variant = "main", dark_variant = "main", styles = { transparency = true } })
    end,
  },
  {
    "nvim-mini/mini.icons",
    lazy = true,
    init = function()
      package.preload["nvim-web-devicons"] = function()
        require("mini.icons").mock_nvim_web_devicons()
        return package.loaded["nvim-web-devicons"]
      end
    end,
    opts = {},
  },
  {
    "nvim-mini/mini.statusline",
    lazy = false,
    dependencies = { "nvim-mini/mini.icons" },
    opts = {},
  },
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      preset = "helix",
      spec = {
        { "<leader>c", group = "code" },
        { "<leader>f", group = "find" },
        { "<leader>g", group = "git" },
        { "<leader>h", group = "hunk" },
        { "<leader>q", group = "session" },
        { "<leader>s", group = "search" },
        { "<leader>t", group = "tabs" },
        { "<leader>u", group = "toggle" },
        { "<leader>y", group = "copy" },
      },
    },
  },
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown", "octo" },
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-mini/mini.icons" },
    opts = { file_types = { "markdown", "octo" } },
  },
}
