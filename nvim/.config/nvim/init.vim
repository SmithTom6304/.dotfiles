" enables syntax highlighting
syntax on

" test

" Better colors
set termguicolors

" number of spaces in a <Tab>
set tabstop=4
set softtabstop=4
set expandtab

" enable autoindents
set smartindent

" number of spaces used for autoindents
set shiftwidth=4

" adds line numbers
set number relativenumber

" columns used for the line number
set numberwidth=4

" highlights the matched text pattern when searching
set incsearch
set nohlsearch

" open splits intuitively
set splitbelow
set splitright

" navigate buffers without losing unsaved work
set hidden

" start scrolling when 8 lines from top or bottom
set scrolloff=8

" Save undo history
set undofile

" Enable mouse support
set mouse=a

" case insensitive search unless capital letters are used
set ignorecase
set smartcase

set noshowmode

set winborder=rounded

nnoremap <Space> <Nop>
let mapleader = ' '

" plugins
call plug#begin('~/.config/nvim/plugged')

Plug 'gruvbox-community/gruvbox'

" telescope and dependencies
Plug 'nvim-lua/plenary.nvim'
Plug 'nvim-telescope/telescope.nvim'
Plug 'nvim-telescope/telescope-fzf-native.nvim', { 'do': 'make' }

" lualine
Plug 'nvim-lualine/lualine.nvim'
" If you want to have icons in your statusline choose one of these
Plug 'nvim-tree/nvim-web-devicons'

" lsp
Plug 'mason-org/mason.nvim'
Plug 'neovim/nvim-lspconfig'

call plug#end()

lua require('tom')

" theme
colorscheme gruvbox
set background=dark

" keybinds
nnoremap <leader>ff :Telescope find_files<Cr>
nnoremap <leader>fb :Telescope buffers<Cr>
nnoremap <leader>fg :Telescope live_grep<Cr>

