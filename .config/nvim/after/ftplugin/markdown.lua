-- =============================================================================
-- Markdown Preview
-- =============================================================================

local function preview()
  local block = vim.env.REX_BLOCK
  if not block or block == "" or vim.fn.executable("rex") == 0 then
    vim.notify("Open Neovim in Rex to preview Markdown.", vim.log.levels.WARN)
    return
  end

  local file = vim.api.nvim_buf_get_name(0)
  if
    vim.bo.buftype ~= ""
    or vim.bo.modified
    or vim.fn.filereadable(file) == 0
  then
    vim.notify("Save the Markdown file before previewing.", vim.log.levels.WARN)
    return
  end

  if vim.fn.executable("mdd") == 0 then
    vim.notify("Install mddog with brew install mddog.", vim.log.levels.ERROR)
    return
  end

  -- Keep focus in Neovim. mddog watches the file for subsequent saves.
  local cmd = {
    "rex",
    "split",
    "-b",
    block,
    "--split=right",
    "--focus=false",
    "--",
    "mdd", -- Match the program name in Rex's resume rule.
    file,
  }
  vim.system(
    cmd,
    { text = true },
    vim.schedule_wrap(function(result)
      if result.code ~= 0 then
        local message = vim.trim(result.stderr or "")
        if message == "" then
          message = "Rex could not open the Markdown preview."
        end
        vim.notify(message, vim.log.levels.ERROR)
      end
    end)
  )
end

vim.api.nvim_buf_create_user_command(0, "Mddog", preview, {
  desc = "Preview Markdown in Rex",
})
vim.keymap.set("n", "<leader>mp", "<cmd>Mddog<cr>", {
  buf = 0,
  desc = "Preview Markdown in Rex",
})

vim.b.undo_ftplugin = vim.b.undo_ftplugin
  .. " | silent! delcommand -buffer Mddog"
  .. " | silent! nunmap <buffer> <leader>mp"
