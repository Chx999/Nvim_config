return {
  {
    "okuuva/auto-save.nvim",
    cmd = "ASToggle", -- 可以用 :ASToggle 开关自动保存
    event = { "InsertLeave", "TextChanged" },
    opts = {
      enabled = true,
      debounce_delay = 135, -- 保存的最小间隔（毫秒）
      execution_message = {
        enabled = true,
        message = function()
          return "AutoSave: saved at " .. vim.fn.strftime("%H:%M:%S")
        end,
      },
    },
  },
}
