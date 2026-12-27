-- Assertions for the extra-plugins-user-spec profile (see check.lua)
return function(t)
  local plugin = require("lazy.core.config").plugins["vim-fugitive"]
  if not plugin then
    t.fail("extraPlugins: vim-fugitive is not in the lazy.nvim spec")
    return
  end
  t.eq("vim-fugitive dir is the extraPlugins package", vim.fn.filereadable(plugin.dir .. "/e2e-extra-plugin"), 1)
end
