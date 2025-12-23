syntax on
filetype on
set relativenumber
set expandtab
set tabstop=2
set shiftwidth=2
set autoindent
set smartindent
set hlsearch
set incsearch
set smartcase
set clipboard=unnamedplus

let mapleader = " "

nnoremap <leader>e :NERDTree<CR>
nnoremap <leader>f :Files<CR>
nnoremap <leader>s :Rg<CR>

" vim-plug

let data_dir = has('nvim') ? stdpath('data') . '/site' : '~/.vim'
if empty(glob(data_dir . '/autoload/plug.vim'))
  silent execute '!curl -fLo '.data_dir.'/autoload/plug.vim --create-dirs  https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

call plug#begin()

" Plug 'tpope/vim-sensible'

Plug 'preservim/nerdtree'

Plug 'junegunn/fzf'
Plug 'junegunn/fzf.vim'

call plug#end()
