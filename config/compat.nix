_: {
  # Neovim nightly deprecated the vim.F helpers in favour of vim.nonnil /
  # vim.npcall, and each call now emits a deprecation message on startup,
  # which fails the nixvim check. plenary.nvim (log.new, popup, border) still
  # calls them, so alias them to the replacements until plugins migrate.
  extraConfigLuaPre = ''
    if vim.nonnil and vim.npcall then
      vim.F.if_nil = vim.nonnil
      vim.F.npcall = vim.npcall
      vim.F.nil_wrap = function(fn)
        return function(...)
          return vim.npcall(fn, ...)
        end
      end
      vim.F.ok_or_nil = function(status, ...)
        if not status then
          return
        end
        return ...
      end
    end
  '';
}
