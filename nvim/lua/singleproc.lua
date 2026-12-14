local M = {}
function M.setup()
  local addr = ""
  local is_win = vim.fn.has("win32") == 1
  if is_win then
    addr = "//./pipe/nvim-single"
  else
    addr = vim.fs.joinpath(vim.env.TMPDIR or "/tmp", "nvim-single")
  end
  local ok, chan = pcall(vim.fn.sockconnect, "pipe", addr, { rpc = true })
  if not ok or chan <= 0 then
    if not is_win and (vim.fn.getftype(addr) == "socket" or vim.fn.filereadable(addr) == 1) then
      os.remove(addr)
    end
    pcall(vim.fn.serverstart, addr)
    return
  end
  local files = vim.fn.argv()
  local cmds = {}
  if type(files) ~= "string" and #files > 0 then
    local escaped = vim.tbl_map(function(file)
      return (vim.fn.fnameescape(vim.fn.fnamemodify(file, ":p")):gsub("'", "''"))
    end, files)
    table.insert(cmds, "execute 'args " .. table.concat(escaped, " ") .. "'")
  end
  local args = vim.v.argv
  local i = 2
  while i <= #args do
    local arg = args[i]
    if arg == "--" then break end
    if arg:match("^%+") then
      local c = arg:sub(2)
      table.insert(cmds, c == "" and "$" or arg:sub(2))
    elseif (arg == "-c" or arg == "--cmd") and args[i + 1] then
      table.insert(cmds, args[i + 1])
      i = i + 1
    end
    i = i + 1
  end
  if #cmds <= 0 then table.insert(cmds, "enew") end
  pcall(vim.rpcrequest, chan, "nvim_command", table.concat(cmds, "|"))
  vim.fn.chanclose(chan)
  vim.cmd("qall!")
end

return M
