" Minimal, useful Vim config

" --- Basics ---
set nocompatible
filetype plugin indent on
syntax on
set encoding=utf-8
set hidden                " allow switching buffers without saving
set autoread              " reload files changed outside Vim
set backspace=indent,eol,start
set mouse=a               " enable mouse support
set clipboard=unnamedplus " use system clipboard when available

" --- UI ---
set number                " absolute line numbers
set relativenumber        " relative numbers for easy motions
set cursorline            " highlight current line
set showcmd               " show partial commands
set showmatch             " briefly jump to matching bracket
set ruler                 " show cursor position
set laststatus=2          " always show status line
set wildmenu              " enhanced command-line completion
set wildmode=longest:full,full
set signcolumn=yes        " avoid text shifting
set scrolloff=5           " keep context around cursor
set sidescrolloff=5
set splitbelow splitright " natural split directions

" --- Colors ---
set termguicolors
set background=dark

" Pure black background while keeping Fogbell's highlighting
augroup pure_black_bg
  autocmd!
  autocmd ColorScheme * highlight Normal      guibg=#000000 ctermbg=NONE
  autocmd ColorScheme * highlight NormalNC    guibg=#000000 ctermbg=NONE
  autocmd ColorScheme * highlight SignColumn  guibg=#000000 ctermbg=NONE
  autocmd ColorScheme * highlight LineNr      guibg=#000000 ctermbg=NONE
  autocmd ColorScheme * highlight CursorLineNr guibg=#000000 ctermbg=NONE
  autocmd ColorScheme * highlight EndOfBuffer guibg=#000000 ctermbg=NONE
  autocmd ColorScheme * highlight VertSplit   guibg=#000000 ctermbg=NONE
augroup END

silent! colorscheme fogbell

" --- Search ---
set incsearch             " search as you type
set hlsearch              " highlight matches
set ignorecase            " case-insensitive search...
set smartcase             " ...unless query has capitals

" --- Indentation & formatting ---
set expandtab             " spaces instead of tabs
set tabstop=4             " visual width of a tab
set shiftwidth=4          " indentation size
set softtabstop=4
set smartindent
set autoindent
set wrap                  " wrap long lines
set linebreak             " wrap at word boundaries

" --- Files & safety ---
set nobackup
set noswapfile
set undofile              " persistent undo
set undodir=~/.vim/undo

" --- Performance / behavior ---
set updatetime=300
set timeoutlen=500
set lazyredraw

" --- Quality of life mappings ---
let mapleader = " "

" Clear search highlight with <leader>h
nnoremap <silent> <leader>h :nohlsearch<CR>

" Easier window navigation
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" Move visual selections up/down
vnoremap J :m '>+1<CR>gv=gv
vnoremap K :m '<-2<CR>gv=gv

" Keep cursor centered when jumping
nnoremap <C-d> <C-d>zz
nnoremap <C-u> <C-u>zz
nnoremap n nzzzv
nnoremap N Nzzzv

" Quick save/quit
nnoremap <leader>w :write<CR>
nnoremap <leader>q :quit<CR>

" Better paste in visual mode (don't overwrite register)
xnoremap <leader>p "_dP

" --- Filetype tweaks ---
augroup vimrc_filetypes
  autocmd!
  autocmd FileType gitcommit setlocal spell
  autocmd FileType markdown,text setlocal spell linebreak
  autocmd FileType make setlocal noexpandtab
augroup END

" Create undo directory if missing
if !isdirectory(expand('~/.vim/undo'))
  silent! call mkdir(expand('~/.vim/undo'), 'p')
endif
