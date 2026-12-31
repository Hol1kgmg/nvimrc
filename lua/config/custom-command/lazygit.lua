-- :LazyGit - lazygitを開く（ターミナルからは `nvim +LazyGit`）

vim.api.nvim_create_user_command("LazyGit", function()
  -- 引数付き起動ではalphaが自動表示されないため、空バッファなら背景に表示する
  if vim.api.nvim_buf_get_name(0) == "" and vim.bo.buftype == "" and not vim.bo.modified then
    vim.cmd("Alpha")
  end
  Snacks.lazygit()
end, { desc = "Open LazyGit" })

local M = {}

-- lazygitを閉じてnvimごと終了する（lazygit/config.yml の Q から --remote-expr で呼ばれる）
function M.quit_nvim()
  -- 呼び出し元のlazygitへ先に応答を返すため、終了処理は遅延させる
  vim.schedule(function()
    for _, buf in ipairs(vim.api.nvim_list_bufs()) do
      if vim.bo[buf].buftype == "terminal" and vim.api.nvim_buf_get_name(buf):match("[:/]lazygit$") then
        vim.api.nvim_buf_delete(buf, { force = true })
      end
    end
    vim.cmd("confirm qall")
  end)
  return ""
end

return M
