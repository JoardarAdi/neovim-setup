## Workflow

- Read the spec and implement only the step I name. Add nothing beyond it.
- Check your work lightly:
    - Neovim starts without errors: `nvim --headless +qa`
    - New keymaps exist: `verbose map <key>`
- Don't build test projects or drive the UI. I check the behavior myself after `ZR`. 

## 0. Prerequisities

### 0.1 Neovim

- Neovim 0.12 or newer
    - The config relies on built-ins that landed in 0.12:
        - `vim-pack`, `vim.lsp.enable`, and the ui2 message UI.

### 0.2 CLI tools

- `git`: `vim.pack` clones plugins with it.
- `tree-sitter` CLI and a C compiler: `nvim-tree-sitter`'s main branch builds parsers locally.
- `curl` and `tar`: parser and blink.cmp binary downloads.
- Node.js + npm: `Mason` installs most language servers through npm.
- `ripgrep` and `fd`: back the text search and the file finder.
- `lazygit` and `git-delta`: the git UI and its diff renderer.

### 0.3 Font

- A Nerd Font, PlemolJP Console NF.
    - Icons appear in the tabline, statusline, completion menu, and file explorer, so a plain font shows boxes

### 0.4 Git

- The config folder is a git directory.
- `.gitignore` lists `nvim-pack-lock.json`

## 1. Foundation

### 1.1 Layout

- `~/.config/nvim`: the config root folder
    - `init.lua`: enables `vim.loader` for faster startup, then requires these files directly, in order:
        1. `.joardar.utils`, assigned to the global `Joardar`
        2. `.joardar.config.options`, `.keymaps`, `.autocmds`, `.commands`, `.workarounds`
        3. `.joardar.plugins`
    - `lua/joardar/`: my config lives here
        - `utils`: shared helpers
            - `init.lua`: returns a table or helper modules, empty for now. Later steps add modules like `utils/editor.lua`, exposed as `editor`
        - `config/`: plain Neovim settings, one file per name above
        - `plugins/`
            - `init.lua`: will install every plugin in one `vim.pack.add` call, then require each group file
            - Each plugin group gets its own file next to it later (e.g., `ui.lua`), which configures its plugins with `require("<plugins>").setup({...})`. 
            `keymaps.lua`: every keymap that uses a plugin, required last so all plugins are set up first. Group files hold no keymaps.
        - Lua files are indented with tabs, formatted by stylua with its defaults.

### 1.2 Leader and basics

- Leader and local leader is **Space**.
- Mouse if **off**. Keyboard-only.
- Clipboard is `unnamedplus`, so yank and paste go through the system clipboard.
- Indent is **2 spaces**: `tabstop`, `shiftwidth`, and `softtabstop` are all **2**, with `expandtab` and `smartindent` **on**.
    - `-` counts as part of a word, so `foo-bar` is one word
        - Fits CSS classes and kebab-case names.

### 1.3 Look of the buffer

- **Hybrid** line number: `number` + `relativenumber` **on**, so the cursor line shows its real number.
- `cursorline` **on**. No wrap, `scrolloff` **10**, `sidescrolloff` **0**.
- `signcolumn` **always on**.
    - Text doesn't jump when git or diagnostic marks appear.
    - `cmdheight` **0** and one global statusline (`laststatus` **3**).
        - Maximizes vertical space.
    - **Rounded** borders on every float (`winborder`).
    - Popup menu: at most **10** rows, slightly see-through (`pumheight` **10**, `pumblend` **10**).
    - Matching brackets flash briefly (`showmatch` **on**, `matchtime` **2**).
    - `title` **on**, so the terminal tab shows the file name.
    - Diagonal `/` fill in empty diff areas. 

### 1.4 Search, files, undo

- `ignorecase` + `smartcase` **on**: case-insensitive until a capital letter is typed.
- `path` adds `**`, so `:find` searches subfolders.
- `:` completion: `wildmode` is `longest:full`, `full`. `wildignore` skips `*/node_modules/*`, `*.o`, `*.obj`, `*.pyc`, `*.class`, `*.jar`.
- `swapfile` and `writebackup` **off**. Persistent undo (`undofile` **on**) lives in `~/.cache/nvim/undodir`.
    - Undo survives closing the file. Swap files only get in the way.
- Snappier timing: `updatetime` **300**, `timeoutlen` **500**, `ttimeoutlen` **0**.
    - Faster CursorHold events, and key sequences resolve without lag.

### 1.5 Splits and folds

- New splits open **below** and to the **right**.
- Folds come from **Treesitter**, with `foldlevel` **99**.
    - Everything starts unfolded, and folds can still be closed by syntax.

## 1.6 Messages

- Neovim 0.12's experimental ui2 handles messages. Turn it on at the end of `config/options.lua`.
    - Short messages: corner popup up to **30%** of the screnn tall, gone after **5 seconds**.
    - Long output (errors, listings like `:ls`, `:verbose`, shell commands and their output, postgres): a scrollable pager up to **half** the screen.
    - Search count, search pattern, completion, `:`completion list, and confirm prompts stay in the command line.
    - Output of a command I typrgoes to the command line too, whatever its kind. It expands over the bottom of the screen until the next day and `Enter` moves it to the pager.
    - tiny-cmdline.nvim shows the `:` command line as a floating box centered left to right, **200%** from the top. It's set up in `plugins/ui.lua`. 
        - With `cmdheight` 0 the command line needs somewhere to appear, and near the top is where the eyes already are. 
 
