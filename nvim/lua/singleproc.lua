local M = {}

function M.remote(argv, files, cwd)
  local cmds, i = {}, 2
  while i <= #argv and argv[i] ~= "--" do
    local a = argv[i]
    if a:sub(1, 1) == "+" then
      cmds[#cmds + 1] = #a == 1 and "$" or a:sub(2)
    elseif (a == "-c" or a == "--cmd") and argv[i + 1] then
      i = i + 1
      cmds[#cmds + 1] = argv[i]
    end
    i = i + 1
  end
  if #files > 0 then
    local paths = vim.tbl_map(function(f)
      if vim.fn.isabsolutepath(f) == 0 then f = vim.fs.joinpath(cwd, f) end
      return vim.fn.fnameescape(f)
    end, files)
    vim.cmd.drop(table.concat(paths, " "))
  elseif #cmds == 0 then
    vim.cmd.enew()
  end
  for _, c in ipairs(cmds) do vim.cmd(c) end
  local b64 = vim.base64.encode(tostring(os.time()))
  vim.fn.chansend(vim.v.stderr, "\27]1337;SetUserVar=nvim_raise=" .. b64 .. "\7")
end

local function get_addr()
  if vim.fn.has("win32") == 1 then return "//./pipe/nvim-single" end
  local dir = vim.env.XDG_RUNTIME_DIR or vim.env.TMPDIR or "/tmp"
  return vim.fs.joinpath(dir, "nvim-single-" .. (vim.env.USER or "user"))
end

function M.setup()
  local addr = get_addr()
  local ok, chan = pcall(vim.fn.sockconnect, "pipe", addr, { rpc = true })
  if not ok or chan <= 0 then
    if vim.fn.getftype(addr) == "socket" then os.remove(addr) end
    pcall(vim.fn.serverstart, addr)
    return
  end
  local rpc_ok, err = pcall(vim.rpcrequest, chan, "nvim_exec_lua", [[require("singleproc").remote(...)]],
    { vim.v.argv, vim.fn.argv(), vim.fn.getcwd() })
  vim.fn.chanclose(chan)
  if rpc_ok then
    vim.cmd("qall!")
  else
    vim.notify("nvim-single: " .. tostring(err), vim.log.levels.WARN)
  end
end

return M
