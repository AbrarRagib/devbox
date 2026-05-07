" ─── Basics ──────────────────────────────────────────────────────────────────
set nocompatible
filetype plugin indent on
syntax enable

" ─── Display ──────────────────────────────────────────────────────────────────
set number
set relativenumber
set cursorline
set colorcolumn=100
set ruler
set showcmd
set showmatch
set scrolloff=8
set sidescrolloff=8
set wrap
set linebreak
set signcolumn=yes

" ─── Indentation ──────────────────────────────────────────────────────────────
set expandtab
set tabstop=2
set softtabstop=2
set shiftwidth=2
set autoindent
set smartindent

" ─── Search ───────────────────────────────────────────────────────────────────
set incsearch
set hlsearch
set ignorecase
set smartcase
nnoremap <Esc><Esc> :nohlsearch<CR>

" ─── Files & Buffers ──────────────────────────────────────────────────────────
set hidden
set nobackup
set noswapfile
set undofile
set undodir=~/.vim/undodir
set autoread
set encoding=utf-8

" Create undodir if it doesn't exist
if !isdirectory(expand('~/.vim/undodir'))
  call mkdir(expand('~/.vim/undodir'), 'p')
endif

" ─── Interface ────────────────────────────────────────────────────────────────
set mouse=a
set backspace=indent,eol,start
set splitright
set splitbelow
set laststatus=2
set wildmenu
set wildmode=list:longest
set shortmess+=I

" ─── Colors ───────────────────────────────────────────────────────────────────
set termguicolors
set background=dark
" Fallback color scheme (override if you have a preferred one)
try
  colorscheme desert
catch
endtry

" ─── Key Mappings ─────────────────────────────────────────────────────────────
let mapleader = " "

" Quick save / quit
nnoremap <leader>w :w<CR>
nnoremap <leader>q :q<CR>
nnoremap <leader>Q :qa!<CR>

" Move between windows
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" Move lines up / down
nnoremap <A-j> :m .+1<CR>==
nnoremap <A-k> :m .-2<CR>==
vnoremap <A-j> :m '>+1<CR>gv=gv
vnoremap <A-k> :m '<-2<CR>gv=gv

" Stay in indent mode
vnoremap < <gv
vnoremap > >gv

" Better beginning/end of line
nnoremap H ^
nnoremap L $

" Open netrw (built-in file explorer)
nnoremap <leader>e :Explore<CR>

" Yank to end of line (consistent with D, C)
nnoremap Y y$

" Keep cursor centred when searching
nnoremap n nzzzv
nnoremap N Nzzzv

" ─── Status Line ──────────────────────────────────────────────────────────────
set statusline=
set statusline+=\ %f
set statusline+=\ %m
set statusline+=%=
set statusline+=\ %y
set statusline+=\ %{&fileencoding?&fileencoding:&encoding}
set statusline+=\ %l:%c
set statusline+=\ 

" ─── File Type Overrides ──────────────────────────────────────────────────────
autocmd FileType python setlocal tabstop=4 shiftwidth=4 softtabstop=4
autocmd FileType go     setlocal noexpandtab tabstop=4 shiftwidth=4
autocmd FileType make   setlocal noexpandtab

" Remove trailing whitespace on save
autocmd BufWritePre * :%s/\s\+$//e
