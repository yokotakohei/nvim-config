local M = {}

-- AI に書き出させたレビュー結果を quickfix に読み込むコマンドを定義します。
--
-- 想定する形式 (1 行 1 指摘):
--   path/to/file.py:42: 変数名が処理内容と合っていません。
--   path/to/file.py:42:5: 列番号付きでも構いません。
--
-- Claude Code には例えば次のように依頼します。
--   「コードは変更せず、指摘だけを `path:line: メッセージ` の形式で
--     .review.txt に書き出してください」
--
-- 使い方:
--   :ReviewLoad            カレント ディレクトリの .review.txt を読み込みます。
--   :ReviewLoad {file}     指定したファイルを読み込みます。
-- 読み込み後は ]q / [q (または :cnext / :cprev) で指摘を順に確認できます。
M.default_file = ".review.txt"

function M.setup()
  vim.api.nvim_create_user_command("ReviewLoad", function(opts)
    local file = opts.args ~= "" and opts.args or M.default_file

    if vim.fn.filereadable(file) == 0 then
      vim.notify("レビュー ファイルが見つかりません: " .. file, vim.log.levels.WARN)
      return
    end

    local lines = vim.fn.readfile(file)
    vim.fn.setqflist({}, " ", {
      title = "Review: " .. file,
      lines = lines,
      efm = "%f:%l:%c: %m,%f:%l: %m",
    })

    -- 形式に合わず読み取れなかった行は数えません。
    local count = 0
    for _, item in ipairs(vim.fn.getqflist()) do
      if item.valid == 1 then
        count = count + 1
      end
    end
    if count == 0 then
      vim.notify("指摘は 0 件です: " .. file, vim.log.levels.INFO)
      return
    end

    vim.cmd("copen")
    vim.notify(count .. " 件の指摘を読み込みました。", vim.log.levels.INFO)
  end, {
    nargs = "?",
    complete = "file",
    desc = "AI のレビュー結果を quickfix に読み込みます",
  })

  -- レビュー結果を読み込みます。
  vim.keymap.set("n", "<leader>rl", "<cmd>ReviewLoad<CR>", { desc = "レビュー結果を読み込む" })
end

return M
