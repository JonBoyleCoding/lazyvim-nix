-- Assertions for the treesitter-nixpkgs profile (see check.lua)
return function(t)
  -- Parsers built from source carry a "+rev-<hash>" version in their store path
  local parser = vim.uv.fs_realpath(vim.fn.stdpath("data") .. "/site/parser/lua.so") or ""
  t.eq("lua parser is a grammar package", parser:find("tree-sitter-lua-", 1, true) ~= nil, true)
  t.eq("lua parser is not built from source", parser:find("+rev-", 1, true) == nil, true)
end
