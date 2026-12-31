-- :LazyGit - lazygitを開く（ターミナルからは `nvim +LazyGit`）

vim.api.nvim_create_user_command("LazyGit", function()
  -- 引数付き起動ではalphaが自動表示されないため、空バッファなら背景に表示する
  if vim.api.nvim_buf_get_name(0) == "" and vim.bo.buftype == "" and not vim.bo.modified then
    vim.cmd("Alpha")
  end
  Snacks.lazygit()
end, { desc = "Open LazyGit" })
