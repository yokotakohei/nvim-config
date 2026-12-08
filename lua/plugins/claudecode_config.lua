local M = {}

-- claudecode.nvim の設定です。
-- Claude Code 本体は WezTerm の別ペインで起動し、`claude --ide` か
-- 起動後の `/ide` コマンドで Neovim に接続する前提です。
-- そのため Neovim 内にはターミナルを作らない provider = "none" にしています。
function M.setup()
  require("claudecode").setup {
    terminal = {
      provider = "none",
    },
  }

  -- 選択範囲を Claude に送ります (自分で書いたコードのレビュー依頼などに使います)。
  vim.keymap.set("v", "<leader>as", "<cmd>ClaudeCodeSend<CR>", { desc = "選択範囲を Claude に送る" })

  -- 現在のバッファーを Claude のコンテキストに追加します。
  vim.keymap.set("n", "<leader>ab", "<cmd>ClaudeCodeAdd %<CR>", { desc = "バッファーを Claude に追加" })

  -- Claude が提案した変更 (diff) を採用 / 却下します。
  vim.keymap.set("n", "<leader>aa", "<cmd>ClaudeCodeDiffAccept<CR>", { desc = "diff を採用" })
  vim.keymap.set("n", "<leader>ad", "<cmd>ClaudeCodeDiffDeny<CR>", { desc = "diff を却下" })

  -- 開いている diff をすべて閉じます。
  vim.keymap.set("n", "<leader>aq", "<cmd>ClaudeCodeCloseAllDiffs<CR>", { desc = "diff をすべて閉じる" })

  -- 接続状態を確認します。
  vim.keymap.set("n", "<leader>ai", "<cmd>ClaudeCodeStatus<CR>", { desc = "Claude の接続状態" })

  -- NvimTree 上のファイルを Claude のコンテキストに追加します。
  vim.api.nvim_create_autocmd("FileType", {
    pattern = "NvimTree",
    callback = function(args)
      vim.keymap.set("n", "<leader>as", "<cmd>ClaudeCodeTreeAdd<CR>",
        { buffer = args.buf, desc = "ファイルを Claude に追加" })
    end,
  })
end

return M
