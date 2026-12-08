local M = {}

-- gitsigns のキーマップを設定します。
-- 「stage 済み = レビュー済み」として運用することを想定しています。
-- ]c / [c は既定で unstaged の hunk だけを辿るので、
-- stage した箇所は飛ばされ、未レビューの箇所だけを順に確認できます。
function M.setup()
  require("gitsigns").setup {
    on_attach = function(bufnr)
      local gitsigns = require("gitsigns")

      local function map(mode, l, r, desc)
        vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc })
      end

      -- 次 / 前の hunk に移動します (diff モード中は本来の ]c / [c を使います)。
      map("n", "]c", function()
        if vim.wo.diff then
          vim.cmd.normal({ "]c", bang = true })
        else
          gitsigns.nav_hunk("next")
        end
      end, "次の hunk")

      map("n", "[c", function()
        if vim.wo.diff then
          vim.cmd.normal({ "[c", bang = true })
        else
          gitsigns.nav_hunk("prev")
        end
      end, "前の hunk")

      -- hunk を stage / unstage します (stage 済みの hunk 上で実行すると unstage します)。
      map("n", "<leader>gs", gitsigns.stage_hunk, "hunk を stage")
      map("v", "<leader>gs", function()
        gitsigns.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
      end, "選択範囲を stage")

      -- hunk の変更を破棄します。
      map("n", "<leader>gr", gitsigns.reset_hunk, "hunk を reset")
      map("v", "<leader>gr", function()
        gitsigns.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
      end, "選択範囲を reset")

      -- バッファー全体を stage / reset します。
      map("n", "<leader>gS", gitsigns.stage_buffer, "バッファーを stage")
      map("n", "<leader>gR", gitsigns.reset_buffer, "バッファーを reset")

      -- hunk の差分をプレビューします。
      map("n", "<leader>gp", gitsigns.preview_hunk, "hunk をプレビュー")
      map("n", "<leader>gi", gitsigns.preview_hunk_inline, "hunk をインラインでプレビュー")

      -- 現在行の blame を表示します。
      map("n", "<leader>gb", function()
        gitsigns.blame_line({ full = true })
      end, "blame を表示")

      -- 未 stage の hunk を quickfix に一覧します (全ファイル / 現在のバッファー)。
      map("n", "<leader>gQ", function() gitsigns.setqflist("all") end, "全 hunk を quickfix へ")
      map("n", "<leader>gq", gitsigns.setqflist, "バッファーの hunk を quickfix へ")

      -- 単語単位の差分表示を切り替えます。
      map("n", "<leader>gw", gitsigns.toggle_word_diff, "単語差分の切替")

      -- hunk をテキスト オブジェクトとして選択します (例: vih, dih)。
      map({ "o", "x" }, "ih", gitsigns.select_hunk, "hunk を選択")
    end,
  }
end

return M
