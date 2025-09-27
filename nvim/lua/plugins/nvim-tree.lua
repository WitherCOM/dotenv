return {
  "nvim-tree/nvim-tree.lua",
  opts = {
    view = {
      preserve_window_proportions = false, -- Disable sticky behavior
    },
    actions = {
      open_file = {
        quit_on_open = true, -- Close the file explorer after opening a file
      },
    },
  },
}
