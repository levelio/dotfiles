-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Make node discoverable when Neovim is started outside a login shell.
--
-- node is managed by fnm, whose PATH entry points at a per-shell temp dir
-- (~/.local/state/fnm_multishells/<pid>_<id>/bin). Neovide runs with
-- `fork = true`, so once the launching shell exits that directory is deleted
-- and every node-based LSP (vtsls, pyright, tailwindcss, jsonls, eslint,
-- emmet) dies with exit code 127. With no LSP attached, LazyVim never creates
-- the buffer-local `gd`/`gD` mappings, so the keys appear to do nothing.
-- Fall back to fnm's stable "default" alias instead: prepend it when node is
-- missing, append it when node already resolves so the shell's choice wins.
do
  local fnm_bin = vim.fn.expand("~/.local/share/fnm/aliases/default/bin")
  if vim.fn.executable(fnm_bin .. "/node") == 1 then
    local path = vim.env.PATH or ""
    local parts = vim.split(path, ":", { plain = true })
    if not vim.tbl_contains(parts, fnm_bin) then
      if vim.fn.executable("node") == 1 then
        vim.env.PATH = path .. ":" .. fnm_bin
      else
        vim.env.PATH = fnm_bin .. ":" .. path
      end
    end
  end
end

vim.g.lazyvim_ts_lsp = "vtsls"
vim.g.lazyvim_python_lsp = "pyright"
vim.g.lazyvim_python_ruff = "ruff"
vim.g.lazyvim_rust_diagnostics = "rust-analyzer"

vim.g.lazyvim_eslint_auto_format = true
vim.g.lazyvim_prettier_needs_config = false

-- Neovide (GUI) runtime options. These only apply when Neovim runs inside
-- Neovide; in a regular terminal vim.g.neovide is unset, so nothing happens.
-- Docs: https://neovide.dev/configuration.html
if vim.g.neovide then
  -- Live font (config.toml also sets this; guifont wins at runtime and makes
  -- Cmd +/- zoom actually change the size). Format: "Family:h<size>".
  vim.o.guifont = "IosevkaTerm Nerd Font Propo,Noto Sans CJK SC:h16"

  -- A little breathing room around the grid feels nicer in a native GUI window.
  vim.g.neovide_padding_top = 8
  vim.g.neovide_padding_bottom = 8
  vim.g.neovide_padding_right = 8
  vim.g.neovide_padding_left = 8

  -- Smooth animations (seconds). 0 disables each effect.
  vim.g.neovide_cursor_animation_length = 0.08
  vim.g.neovide_scroll_animation_length = 0.3
  vim.g.neovide_scroll_animation_far_lines = 1

  -- Subtle cursor trail. 0 = no trail; larger = longer smear.
  vim.g.neovide_cursor_trail_size = 0.4

  -- Keep the pointer out of the way while typing.
  vim.g.neovide_hide_mouse_when_typing = true

  -- Floating-window glass: blur + drop shadow (needs multigrid, on by default).
  vim.g.neovide_floating_blur = true
  vim.g.neovide_floating_blur_amount_x = 2.0
  vim.g.neovide_floating_blur_amount_y = 2.0
  vim.g.neovide_floating_shadow = true
  vim.g.neovide_floating_z_height = 8

  -- Remember the window size across launches.
  vim.g.neovide_remember_window_size = true

  -- Treat the LEFT Option key as Meta so <M-...> mappings reach Neovim; leave
  -- the right Option key free for typing accented characters. Set to false
  -- (or remove) if you never use Option-based mappings.
  vim.g.neovide_input_macos_alt_key_is_meta = "only_left"

  -- Window transparency (1.0 = opaque, <1.0 = see-through). Requires a macOS
  -- compositor. Also set tokyonight `transparent = true` for a clean blend.
  -- vim.g.neovide_transparency = 0.9
end
