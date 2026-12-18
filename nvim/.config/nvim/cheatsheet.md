# Neovim keymaps

Leader is **Space**. On the Danish layout `langmap` turns `æ ø Æ Ø å` into `[ ] { } @`, so every
`[x` / `]x` key is written the way it is typed: `æx` / `øx`.

Lost? Pause after `<leader>`, `æ`, `ø` or `g` and which-key shows what comes next. `<leader>?` lists
this buffer's keys, `<leader>sk` searches every keymap by description, `<leader>h` opens this sheet and
`<leader>sb` searches it.

## Learning path

One week at a time. Reach for the rest through which-key until they stick.

### Week 1: get around

| Key | Action |
| --- | --- |
| `<leader><space>` | Find files |
| `<leader>/` | Grep the project |
| `<leader>,` | Switch buffer (Enter right away = previous buffer) |
| `<leader>e` | Toggle the file tree |
| `gd` | Go to definition |
| `K` | Hover documentation |
| `grr` | References |
| `<C-o>` / `<C-i>` | Jump back / forward |
| `<C-h>` `<C-j>` `<C-k>` `<C-l>` | Move between windows |
| `H` / `L` | Previous / next buffer |
| `<C-s>` | Save |
| `<Esc>` | Clear search highlight and multicursors |

### Week 2: write code

| Key | Action |
| --- | --- |
| `gra` | Code action |
| `grn` | Rename symbol |
| `ød` / `æd` | Next / previous diagnostic, with its message |
| `<leader>cf` | Format |
| `<C-y>` | Accept completion |
| `<leader>sw` | Grep the word under the cursor (Visual: the selection) |
| `<leader>ss` | Symbols in this file |
| `<leader>sR` | Resume the last picker |
| `øh` / `æh` | Next / previous git hunk |
| `<leader>gs` | Stage hunk (Visual: selected lines) |
| `<leader>gg` | Lazygit |

### Week 3: power moves

| Key | Action |
| --- | --- |
| `øø` / `ææ` | Next / previous use of the symbol under the cursor |
| `Q` | Add or remove a multicursor here |
| `zq{motion}` | Multicursor at every target of a motion, e.g. `zq*` |
| `<C-q>` | In a picker: send all results to the quickfix list |
| `øq` / `æq` | Next / previous quickfix item |
| `<leader>xq` | Toggle the quickfix list |
| `åq` / `åå` | Play macro `q` / repeat the last macro |
| `<M-j>` / `<M-k>` | Move line or selection down / up (left Option) |
| `<C-'>` | Toggle the terminal |
| `<leader>uf` | Toggle format on save |
| `<leader>gY` | Copy the git URL of the line or selection |
| `an` / `in` | Visual: grow / shrink the selection by syntax node |

## Reference

### Files and buffers

| Key | Action |
| --- | --- |
| `<leader><space>` / `<leader>ff` | Find files |
| `<leader>fg` | Git files |
| `<leader>fr` | Recent files |
| `<leader>fR` | Recent files in this directory |
| `<leader>,` / `<leader>fb` | Buffers |
| `<leader>fc` | Neovim config files |
| `<leader>fn` | New file |
| `<leader>e` | Toggle the file tree |
| `<leader>E` | Reveal the current file in the tree |
| `H` / `L` | Previous / next buffer |
| `æb` / `øb` | Previous / next buffer |
| `<leader>bb` | Alternate buffer |
| `<leader>bd` | Delete buffer, keep the window |
| `<leader>bo` | Delete other buffers |
| `<leader>.` | Scratch buffer |
| `<leader>S` | Select a scratch buffer |
| `<C-s>` | Save |
| `<leader>qq` | Quit all |
| `ZR` | Restart Neovim, keeping the session |

### Search

| Key | Action |
| --- | --- |
| `<leader>/` / `<leader>sg` | Grep the project |
| `<leader>sw` | Word under the cursor (Visual: the selection) |
| `<leader>sb` | Lines in this buffer |
| `<leader>ss` | Symbols in this file |
| `<leader>sS` | Symbols in the workspace |
| `<leader>sh` | Help |
| `<leader>sk` | Keymaps |
| `<leader>sC` | Commands |
| `<leader>sc` / `<leader>:` | Command history |
| `<leader>sd` | Diagnostics, all files |
| `<leader>sD` | Diagnostics, this buffer |
| `<leader>sm` | Marks |
| `<leader>s"` | Registers |
| `<leader>sj` | Jumplist |
| `<leader>sq` | Quickfix list |
| `<leader>sl` | Location list |
| `<leader>sR` | Resume the last picker |
| `*` / `#` | Search the word under the cursor forward / backward |

### Code and LSP

| Key | Action |
| --- | --- |
| `gd` | Definition |
| `gD` | Declaration |
| `grr` | References |
| `gri` | Implementations |
| `grt` | Type definition |
| `gO` | Symbols in this file |
| `K` | Hover documentation |
| `gra` | Code action (Normal or Visual) |
| `grn` | Rename symbol |
| `grx` | Run code lens |
| `<C-s>` | Insert mode: signature help |
| `øø` / `ææ` | Next / previous use of the symbol under the cursor |
| `<leader>cf` | Format |
| `<leader>cR` | Rename file, updating imports |
| `<leader>cl` | LSP info |
| `<leader>cm` | Mason |
| `gcc` / `gc{motion}` | Comment line / comment motion |

### Diagnostics and lists

| Key | Action |
| --- | --- |
| `ød` / `æd` | Next / previous diagnostic |
| `øe` / `æe` | Next / previous error |
| `øw` / `æw` | Next / previous warning |
| `<leader>cd` | Diagnostics on this line |
| `<leader>xq` | Toggle the quickfix list |
| `<leader>xl` | Toggle the location list |
| `øq` / `æq` | Next / previous quickfix item |
| `øQ` / `æQ` | Last / first quickfix item |
| `øl` / `æl` | Next / previous location list item |

### Git

| Key | Action |
| --- | --- |
| `<leader>gg` | Lazygit |
| `<leader>gl` | Lazygit log |
| `<leader>gf` | History of this file |
| `øh` / `æh` | Next / previous hunk |
| `øH` / `æH` | Last / first hunk |
| `<leader>gs` | Stage or unstage hunk (Visual: lines) |
| `<leader>gr` | Reset hunk (Visual: lines) |
| `<leader>gS` | Stage buffer |
| `<leader>gR` | Reset buffer |
| `<leader>gp` | Preview hunk |
| `<leader>gb` | Blame line |
| `<leader>gd` | Diff against the index |
| `<leader>gD` | Diff against the last commit |
| `<leader>gq` | All hunks to the quickfix list |
| `<leader>gB` | Open in the browser |
| `<leader>gY` | Copy the git URL |
| `ih` | Text object: inside hunk, e.g. `vih` |
| `<leader>ub` | Toggle inline blame |

### Editing

| Key | Action |
| --- | --- |
| `<M-j>` / `<M-k>` | Move line or selection down / up |
| `<` / `>` | Visual: indent and keep the selection |
| `Q` | Add or remove a multicursor here |
| `zq{motion}` | Multicursor at every target of a motion |
| `gQ` | Restore the last multicursors |
| `<Esc>` | Clear search highlight and multicursors |
| `åq` / `åå` | Play macro `q` / repeat the last macro |
| `an` / `in` | Visual: parent / child syntax node |
| `æn` / `øn` | Visual: previous / next sibling node |
| `Æ` / `Ø` | Previous / next paragraph |

### Windows

| Key | Action |
| --- | --- |
| `<C-h>` `<C-j>` `<C-k>` `<C-l>` | Move between windows |
| `<leader>wv` | Split right |
| `<leader>ws` | Split below |
| `<leader>wq` | Close window |
| `<leader>wo` | Close all other windows |
| `<C-w><Space>` | Window mode: repeat `<` `>` `+` `-` to resize |
| `<C-w>=` | Equalise window sizes |
| `<leader>uZ` | Zoom window |
| `<leader>uz` | Zen mode |

### UI toggles

| Key | Action |
| --- | --- |
| `<leader>uw` | Wrap |
| `<leader>us` | Spelling |
| `<leader>ul` | Line numbers |
| `<leader>uL` | Relative numbers |
| `<leader>ud` | Diagnostics |
| `<leader>uh` | Inlay hints |
| `<leader>uT` | Treesitter highlighting |
| `<leader>ub` | Inline git blame |
| `<leader>uf` | Format on save, everywhere |
| `<leader>uF` | Format on save, this buffer |
| `<leader>un` | Dismiss notifications |
| `<leader>n` | Notification history |

### Terminal and misc

| Key | Action |
| --- | --- |
| `<C-'>` | Toggle the terminal, also from inside it |
| `<leader>ft` | Terminal |
| `<Esc><Esc>` | Terminal: back to Normal mode, then `q` hides it |
| `<leader>l` | Lazy, the plugin manager |
| `<leader>?` | Keymaps of this buffer |
| `<leader>h` | This cheat sheet |

### Inside Telescope

| Key | Action |
| --- | --- |
| `<C-n>` / `<C-p>` | Next / previous result |
| `<C-x>` / `<C-v>` / `<C-t>` | Open in a split / vertical split / tab |
| `<Tab>` | Mark a result |
| `<C-q>` | All results to the quickfix list |
| `<M-q>` | Marked results to the quickfix list |
| `<C-u>` / `<C-d>` | Scroll the preview |
| `<Esc>` then `?` | All picker keys |
| `<C-c>` | Close |

### Completion

| Key | Action |
| --- | --- |
| `<C-y>` | Accept |
| `<C-n>` / `<C-p>` | Next / previous item |
| `<C-e>` | Cancel |
| `<C-space>` | Open the menu, or toggle docs |
| `<C-b>` / `<C-f>` | Scroll docs |
| `<C-k>` | Toggle signature help |
| `<Tab>` / `<S-Tab>` | Next / previous snippet field |

### Inside Neo-tree

| Key | Action |
| --- | --- |
| `l` / `h` | Open / close |
| `s` / `S` | Open in a vertical split / split |
| `a` | Add a file (end with `/` for a folder) |
| `d` | Delete |
| `r` | Rename |
| `m` / `c` | Move / copy |
| `y` / `x` / `p` | Copy / cut / paste |
| `Y` | Copy the path |
| `O` | Open with the system app |
| `H` | Toggle hidden files |
| `/` | Filter |
| `<` / `>` | Previous / next source: files, buffers, git |
| `æg` / `øg` | Previous / next git change |
| `?` | All tree keys |
| `q` | Close |

### Inside lazygit

| Key | Action |
| --- | --- |
| `?` | All lazygit keys |
| `q` | Quit |

### Danish layout

| Key | Action |
| --- | --- |
| `æ` / `ø` | `[` / `]` |
| `Æ` / `Ø` | `{` / `}` |
| `å` | `@` |
