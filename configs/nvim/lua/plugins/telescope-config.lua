return {
  "nvim-telescope/telescope.nvim",
  keys = {
    {
      "<leader>ff",
      function()
        require("telescope.builtin").find_files({
          cwd = vim.fn.expand("~"),
          hidden = true,
        })
      end,
      desc = "Find Files (Home Directory)",
    },
  },
}
