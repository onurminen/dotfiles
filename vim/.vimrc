" Minimal Vim configuration, matching the dependency-free parts of ~/.config/nvim.
" Everything here is built in to Vim; no plugin manager or external tools are used.

if &compatible
  set nocompatible
endif

let mapleader = ' '
let maplocalleader = ' '

" UI
set number
set relativenumber
set cursorline
if exists('+signcolumn')
  set signcolumn=yes
endif
if exists('+termguicolors')
  set termguicolors
endif
set scrolloff=8
set list
set listchars=tab:»\ ,trail:·,nbsp:␣
set nowrap
set noshowmode
set laststatus=2

" Editing
set tabstop=4
set shiftwidth=4
set expandtab
set smartindent
if has('clipboard') || has('clipboard_provider')
  set clipboard=unnamedplus
endif

" Search
set ignorecase
set smartcase
set hlsearch
set incsearch

" Behavior
set splitright
set splitbelow
if has('persistent_undo')
  set undofile
endif
set noswapfile
set updatetime=250
set timeoutlen=400
if has('mouse')
  set mouse=a
endif
set confirm
if has('popupwin')
  set completeopt=menuone,noinsert,popup
else
  set completeopt=menuone,noinsert
endif

" Built-in filetype detection, indentation, and syntax highlighting.
filetype plugin indent on
syntax enable

" Clear search highlighting with Escape.
nnoremap <silent> <Esc> :nohlsearch<CR><Esc>

" Window navigation.
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" Keep the visual selection when moving or indenting it.
xnoremap J :move '>+1<CR>gv=gv
xnoremap K :move '<-2<CR>gv=gv
xnoremap < <gv
xnoremap > >gv

" Convenience mappings from the Neovim setup.
nnoremap <C-a> gg0vG$
xnoremap <C-c> y
nnoremap <silent> <C-s> :write<CR>
inoremap <silent> <C-s> <C-o>:write<CR>
xnoremap <silent> <C-s> :<C-u>write<CR>
nnoremap <silent> <leader>w :write<CR>

augroup bare_vimrc
  autocmd!
  " Restore a vertical-bar cursor after leaving Vim when the terminal supports it.
  if exists('+guicursor')
    autocmd VimLeave * set guicursor=a:ver25
  endif
augroup END
