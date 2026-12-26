# Neovim Setup 2.0 (Agentic Coding Towards 2027)

Based on Takuya Matsuyama (`craftzdog` / `devaslife`) — *"Effective Neovim setup for agentic coding towards 2027"* (`BhGWcQtq408`).
Philosophy: Move away from heavy pre-packaged distributions (like LazyVim) to a lean, native-first Neovim 0.12+ config built around **code review, fast navigation, LSP diagnostics, and git diffs** alongside terminal AI coding agents.

## Workflow

- Read the spec and implement only the step I name. Add nothing beyond it.
- Check your work lightly:
    - Neovim starts without errors: `nvim --headless +qa`
    - New keymaps exist: `verbose map <key>`
- Don't build test projects or drive the UI. I check the behavior myself after `ZR`.

---

## 0. Prerequisites

### 0.1 Neovim

- **Neovim 0.12 or newer**
    - Relies on native 0.12 built-ins:
        - `vim.pack` (built-in plugin manager + `nvim-pack-lock.json`)
        - `vim.lsp.enable` (native LSP configuration)
        - `ui2` (built-in experimental message/pager/cmdline UI)
        - `:restart` (reload Neovim cleanly)

### 0.2 CLI tools

- `git`: `vim.pack` clones plugins with it.
- `tree-sitter` CLI and a C compiler: `nvim-treesitter` (`main` branch) builds parsers locally.
- `curl` and `tar`: parser and `blink.cmp` binary downloads.
- Node.js + npm: `mason.nvim` installs most language servers through npm.
- `ripgrep` and `fd`: back text search and file finding.
- `lazygit` and `git-delta`: git TUI and diff renderer.
- `stylua`: Lua formatter (default tab indentation).

### 0.3 Font & Terminal

- **Font:** Nerd Font (`PlemolJP Console NF`) for icons in the tabline, statusline, completion menu, and file explorer.
- **Terminal / Multiplexer:** Ghostty (true color, undercurl) with `tmux` or `herdr` for running AI coding agents side-by-side with Neovim.

### 0.4 Git

- Config folder (`~/.config/nvim`) is a git repository.
- `.gitignore` lists `nvim-pack-lock.json` and `lua/joardar/plugins/local.lua`.

---

## 1. Foundation

### 1.1 Layout

- `~/.config/nvim`
    - `init.lua`: enables `vim.loader.enable()`, then requires in order:
        1. `joardar.utils` (assigned to global `Joardar`)
        2. `joardar.config.options`, `.keymaps`, `.autocmds`, `.commands`, `.workarounds`
        3. `joardar.plugins`
    - `lua/joardar/`:
        - `utils/`: shared helpers (`init.lua`, `editor.lua`, path-copying helpers, etc.)
        - `config/`: plain Neovim settings (`options.lua`, `keymaps.lua`, `autocmds.lua`, `commands.lua`, `workarounds.lua`)
        - `plugins/`:
            - `init.lua`: installs every plugin in a single `vim.pack.add({...})` call, then requires each plugin group file (`ui.lua`, `editor.lua`, `lsp.lua`, `git.lua`, etc.)
            - `keymaps.lua`: all plugin keymaps, required last so all plugins are initialized first (group files hold no keymaps)
            - `local.lua` (optional, gitignored): machine-local overrides
    - All Lua files are indented with tabs and formatted with `stylua` defaults.

### 1.2 Leader and basics

- Leader and local leader: **Space** (`" "`).
- Mouse: **off** (`mouse = ""`), keyboard-only.
- Clipboard: `unnamedplus` (shared with system clipboard).
- Indent: **2 spaces** (`tabstop`, `shiftwidth`, `softtabstop = 2`, `expandtab = true`, `smartindent = true`).
- `iskeyword` includes `-` (treats `foo-bar` as one word for CSS/kebab-case).

### 1.3 Buffer look

- Hybrid line numbers (`number = true`, `relativenumber = true`).
- `cursorline = true`, `wrap = false`, `scrolloff = 10`, `sidescrolloff = 0`.
- `signcolumn = "yes"` (prevents text shifting when git/diagnostic signs appear).
- `cmdheight = 0`, global statusline (`laststatus = 3`).
- `winborder = "rounded"` on floating windows.
- `pumheight = 10`, `pumblend = 10`.
- `showmatch = true`, `matchtime = 2`, `title = true`.
- `fillchars` sets `diff = "/"`.

### 1.4 Search, files, undo

- `ignorecase = true`, `smartcase = true`.
- `path:append("**")` for `:find`.
- `wildmode = { "longest:full", "full" }`, `wildignore` skips `*/node_modules/*`, `*.o`, `*.obj`, `*.pyc`, `*.class`, `*.jar`.
- `swapfile = false`, `writebackup = false`, `undofile = true` in `~/.cache/nvim/undodir`.
- `updatetime = 300`, `timeoutlen = 500`, `ttimeoutlen = 0`.

### 1.5 Splits and folds

- `splitbelow = true`, `splitright = true`.
- Treesitter folds (`foldmethod = "expr"`, `foldexpr = "v:lua.vim.treesitter.foldexpr()"`, `foldlevel = 99`).

### 1.6 Messages (`ui2`)

- Enable `require("vim._core.ui2").enable({...})` at the end of `config/options.lua`:
    - Short messages (`msg`): corner popup, `height = 0.3`, `timeout = 5000`.
    - Long output (`pager`): scrollable pager, `height = 0.5` (errors, `:ls`, `:verbose`, shell output, progress).
    - Cmdline (`cmd`): `search_count`, `search_cmd`, `completion`, `wildlist`, `typed_cmd`, `empty`, `confirm`.

### 1.7 Core autocmds & keymaps

- **Auto-reload external edits (crucial for agentic coding):**
    - `autoread = true` in `options.lua`.
    - `FocusGained`, `BufEnter`, `CursorHold` autocmd running `checktime` so files edited by an AI agent reload immediately.
- **Highlight on yank:** `TextYankPost` autocmd.
- **Window & buffer navigation:** clean keymaps for splits, resizing, and buffer/tab switching.

---

## 2. UI (`plugins/ui.lua`)

- **Colorscheme:** `craftzdog/solarized-osaka.nvim` (transparent/dark Solarized Osaka theme tuned for modern UIs and Treesitter/LSP highlights).
- **Icons:** `nvim-tree/nvim-web-devicons` (or `echasnovski/mini.icons`).
- **Statusline:** `nvim-lualine/lualine.nvim` (branch, diff, diagnostics, filename, mode).
- **Tabline / Buffers:** `akinsho/bufferline.nvim` (tab/buffer indicators).
- **Window labels:** `b0o/incline.nvim` (floating filename badge in the top-right of each split).
- **UI utilities:** `folke/snacks.nvim` (indent guides, notifier/words/input enhancements).

---

## 3. Navigation & Parsing (`plugins/editor.lua`)

- **Fuzzy finder / Picker:** `folke/snacks.nvim` (`Snacks.picker` for files, live grep, buffers, git status, LSP symbols) backed by `ripgrep` and `fd`.
- **File explorer:** `stevearc/oil.nvim` (edit filesystem directories like a normal buffer, mapped to `-`) and/or `Snacks.explorer`.
- **Treesitter:** `nvim-treesitter/nvim-treesitter` (`main` branch) for syntax highlighting, indentation, and folds.

---

## 4. LSP, Completion & Formatting (`plugins/lsp.lua`)

- **Package installer:** `mason-org/mason.nvim` (installs LSP servers, formatters, linters).
- **LSP configs + Native enablement:** `neovim/nvim-lspconfig` combined with Neovim 0.12's `vim.lsp.enable({...})` and `vim.lsp.config(...)` per-server overrides (e.g. `lua_ls`, `vtsls`/`ts_ls`, `tailwindcss`, `jsonls`, `yamlls`).
- **Diagnostics:** clean virtual text / floating diagnostic keymaps (`[d`, `]d`, `<leader>cd`).
- **Completion:** `saghen/blink.cmp` (fast Rust-backed completion with `lsp`, `path`, `snippets`, `buffer` sources).
- **Formatting:** `stevearc/conform.nvim` (format-on-save and `<leader>cf`, e.g. `stylua` for Lua, `prettier` for web/markdown/JSON).

---

## 5. Git Integration & Diffs (`plugins/git.lua`)

- **Gutter signs & inline blame:** `lewis6991/gitsigns.nvim` (hunk navigation `]h` / `[h`, stage/reset hunk, preview hunk, inline blame toggle).
- **Git TUI & Diff review:** `lazygit` (opened in a floating terminal via `Snacks.lazygit` on `<leader>gg`) paired with `git-delta` for clean side-by-side/syntax-highlighted diffs when reviewing agent changes.

---

## 6. Agentic Coding Workflow (`utils/` + `config/keymaps.lua`)

Designed for pairing Neovim with terminal AI agents (Claude Code, etc.):

### 6.1 Copy paths for agents

- Helper functions + keymaps to copy buffer context to the system clipboard (`+`) for pasting into agent prompts:
    - Copy relative file path (e.g. `lua/joardar/config/options.lua`)
    - Copy absolute file path
    - Copy relative path with current line number or visual selection range (e.g. `path/to/file.lua:42` or `path/to/file.lua:10-25`)

### 6.2 Agent loop helpers

- **Instant refresh:** `autoread` + `checktime` autocmds keep buffers synced as agents edit files.
- **Fast diff inspection:** `<leader>gg` (`lazygit` + `git-delta`) and `gitsigns` hunk previews to verify agent edits before committing.
- **Spec-driven config:** Keep setup specs in Markdown (`gemini/*.md`) so AI agents can implement and verify incremental steps cleanly with `nvim --headless +qa`.
