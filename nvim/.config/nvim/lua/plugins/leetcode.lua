return {
  -- LeetCode 刷题：侧栏题面 + 本地 run/submit，不依赖 leetcode-cli / Python
  -- 文档：https://github.com/kawre/leetcode.nvim
  -- 登录：:Leet cookie update  粘贴浏览器里的 LEETCODE_SESSION
  {
    "kawre/leetcode.nvim",
    lazy = false,
    dependencies = {
      "folke/snacks.nvim", -- picker（LazyVim 默认）
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
    },
    opts = {
      lang = "typescript",
      cn = { enabled = true }, -- 用力扣国内站
      storage = {
        -- 题目文件落到这里，方便 git 管理刷题记录
        home = vim.fn.expand("~/Projects/myself/leetcode"),
      },
      -- 题面默认在左侧 40% 宽；:Leet desc toggle 开关
    },
    -- 键位前缀 <leader>p（problem）；<leader>l / <leader>c / <leader>a 已被占用
    keys = {
      { "<leader>pm", "<cmd>Leet<CR>", desc = "LeetCode 菜单" },
      { "<leader>pl", "<cmd>Leet list<CR>", desc = "题目列表" },
      { "<leader>pd", "<cmd>Leet daily<CR>", desc = "每日一题" },
      { "<leader>pr", "<cmd>Leet run<CR>", desc = "运行" },
      { "<leader>ps", "<cmd>Leet submit<CR>", desc = "提交" },
      { "<leader>px", "<cmd>Leet desc toggle<CR>", desc = "切换题面" },
      { "<leader>po", "<cmd>Leet open<CR>", desc = "浏览器打开" },
    },
  },
}
