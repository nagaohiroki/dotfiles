local M = {}
local function open_buffer(chan)
  vim.cmd("silent! wshada")
  local cmd = "silent! rshada! | normal! `0"
  if vim.api.nvim_buf_get_name(0) == "" then cmd = "enew" end
  pcall(vim.rpcrequest, chan, "nvim_command", cmd)
  vim.fn.chanclose(chan)
  vim.cmd("qall!")
end
local function get_alive_server()
  local server = vim.g.NVIM_SINGLETON
  if type(server) ~= "string" or server == "" or server == vim.v.servername then
    return nil
  end
  local ok, chan = pcall(vim.fn.sockconnect, "pipe", server, { rpc = true })
  if ok and chan > 0 then return chan end
  return nil
end
function M.setup()
  vim.cmd("silent! rshada!")
  local chan = get_alive_server()
  if not chan then
    vim.g.NVIM_SINGLETON = vim.v.servername
    vim.cmd("silent! wshada")
    return false
  end
  vim.opt.swapfile = false
  vim.opt.writebackup = false
  vim.api.nvim_create_autocmd("VimEnter", { callback = function() open_buffer(chan) end })
  return true
end

return M
