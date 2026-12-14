-- Assertions for the extra-plugins profile (see check.lua)
return function(t)
  local plugin = require("lazy.core.config").plugins["undotree"]
  if not plugin then
    t.fail("extraPlugins: undotree is not in the lazy.nvim spec")
    return
  end
  t.eq("undotree is loaded", plugin._.loaded ~= nil, true)
  t.eq("undotree dir is in the dev path", vim.fn.isdirectory(plugin.dir .. "/plugin"), 1)
  t.eq("undotree command exists", vim.fn.exists(":UndotreeToggle"), 2)
end
