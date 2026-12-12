return {
  {
    "saghen/blink.cmp",

    opts = {
      keymap = {
        preset = "default",

        ["<CR>"] = {
          "select_and_accept",
          "fallback",
        },
      },

      completion = {
        list = {
          selection = {
            preselect = true,
            auto_insert = true,
          },
        },
      },
    },
  },
}
