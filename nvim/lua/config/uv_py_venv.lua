require("lspconfig").pyright.setup({
  on_init = function(client)
    local cwd = client.config.root_dir
    local venv = cwd .. "/.venv"
    if vim.fn.isdirectory(venv) == 1 then
      client.config.settings.python = {
        pythonPath = venv .. "/bin/python",
      }
    end
  end,
})
