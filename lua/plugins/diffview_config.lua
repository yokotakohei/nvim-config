local M = {}

-- diffview のキーマップを設定します。
-- 複数ファイルにまたがる変更や、コミット単位での見直しに使います。
function M.setup()
  require("diffview").setup {}

  -- 作業ツリーの変更 (未コミット分) を一覧表示します。
  vim.keymap.set("n", "<leader>gd", "<cmd>DiffviewOpen<CR>", { desc = "Diffview を開く" })

  -- 現在のファイルの履歴を表示します。
  vim.keymap.set("n", "<leader>gh", "<cmd>DiffviewFileHistory %<CR>", { desc = "ファイル履歴" })

  -- リポジトリ全体のコミット履歴を表示します。
  vim.keymap.set("n", "<leader>gH", "<cmd>DiffviewFileHistory<CR>", { desc = "コミット履歴" })

  -- Diffview を閉じます。
  vim.keymap.set("n", "<leader>gc", "<cmd>DiffviewClose<CR>", { desc = "Diffview を閉じる" })
end

return M
