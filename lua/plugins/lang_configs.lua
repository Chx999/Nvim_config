return {
  -- 1. Python LSP (pyright) 和格式化/整理工具 (black/isort)
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        -- Python LSP Server: 推荐使用 pyright
        pyright = {},
      },
    },
  },

  -- 2. Java LSP (jdtls)
  -- 需要安装 Java Development Kit (JDK) 才能运行 JDTLS
  -- LazyVim 会自动处理 jdtls 的下载和配置
  {
    "nvim-java/nvim-java-core",
    lazy = false,
    ft = { "java" },
  },

  -- 3. 其他 Python 工具 (如调试和 Linting)
  {
    "mfussenegger/nvim-dap", -- 调试器
    ft = "python",
    dependencies = {
      "rcarriga/nvim-dap-ui",
      -- 如果您计划使用 Python 调试，还需要 dap-python
      -- { "mfussenegger/nvim-dap-python", ft = "python", config = function() require("dap-python").setup() end },
    },
  },

  -- 4. Tree-sitter (语法高亮和结构化编辑)
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = { "python", "java", "json" },
    },
  },
}
