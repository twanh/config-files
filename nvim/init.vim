" auto-install vim-plug
if empty(glob('~/.config/nvim/autoload/plug.vim'))
  silent !curl -fLo ~/.config/nvim/autoload/plug.vim --create-dirs
    \ https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim
  autocmd VimEnter * PlugInstall
  autocmd VimEnter * PlugInstall | source $MYVIMRC
endif

call plug#begin('~/.config/nvim/autoload/plugged')
" Themes
Plug 'ayu-theme/ayu-vim'
Plug 'dracula/vim'

" LSP
Plug 'neovim/nvim-lspconfig'
Plug 'nvim-lua/completion-nvim' " For autocompletion

" Treesitter
Plug 'nvim-treesitter/nvim-treesitter', {'do': ':TSUpdate'} " Note: install language with: TSInstall {language}

" Telescope
Plug 'nvim-lua/popup.nvim'
Plug 'nvim-lua/plenary.nvim'
Plug 'nvim-telescope/telescope.nvim'

" Better vue syntax highlighting
Plug 'darthmall/vim-vue'

" Git
Plug 'tpope/vim-fugitive'
Plug 'mhinz/vim-signify'
Plug 'tpope/vim-rhubarb'
Plug 'junegunn/gv.vim'

" Commentary (comment out code)
Plug 'tpope/vim-commentary'

" Codi
Plug 'metakirby5/codi.vim'

" Airline
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'

Plug 'preservim/tagbar'
call plug#end()

" Theme 
syntax enable
set termguicolors     " enable true colors support
let ayucolor="mirage" " for mirage version of theme

" colorscheme ayu
colorscheme dracula 

" General sets
set hidden
set encoding=utf-8
set fileencoding=utf-8
set ruler
set tabstop=2
set shiftwidth=2
set smartindent
set nobackup
set noswapfile
set number
set background=dark


" Autocomple settings
set completeopt=menuone,noinsert,noselect
let g:completion_matching_strategy_list = ['exact', 'substring', 'fuzzy']


" Enable TS language server
lua require'lspconfig'.tsserver.setup{}
" Enable vue language server
lua require'lspconfig'.vuels.setup{}
" Enable completion
lua require'lspconfig'.tsserver.setup{on_attach=require'completion'.on_attach}
lua require'lspconfig'.vuels.setup{on_attach=require'completion'.on_attach}

" Enable telescope shortcuts
nnoremap <leader>ff <cmd>Telescope find_files<cr>
nnoremap <leader>fg <cmd>Telescope git_files<cr>
nnoremap <leader>fq <cmd>Telescope lsp_document_symbols<cr>
nnoremap <leader>fwq <cmd>Telescope lsp_worskpace_symbols<cr>
nnoremap <leader>fa <cmd>Telescope lsp_code_action<cr>
nnoremap <leader>fh <cmd>Telescope help_tags<cr>

" Enable treesitter
lua require'nvim-treesitter.configs'.setup { highlight = { enable = true } }

" LSP 
nnoremap <silent> gD <Cmd> lua vim.lsp.buf.declaration()<CR>
nnoremap <silent> gd <Cmd> lua vim.lsp.buf.definition()<CR>
nnoremap <silent> gi <Cmd> lua vim.lsp.buf.implementation()<CR>
nnoremap <silent> K <Cmd> lua vim.lsp.buf.hover()<CR>
" Does not work perfectly?
nnoremap <space> rn <Cmd> lua vim.lsp.buf.rename()<CR>
nnoremap <silent> [d <Cmd> lua vim.lsp.diagnostic.goto_prev()<CR>
nnoremap <silent> d[ <Cmd> lua vim.lsp.diagnostic.goto_next()<CR>

" Use just ctr+hjkl to move windows
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" Use alt + hjkl to resize windows
nnoremap <M-j> :resize -2<CR>
nnoremap <M-k> :resize +2<CR>
nnoremap <M-h> :vertical resize -2<CR>
nnoremap <M-l> :vertical resize +2<CR>

" Codi settings
highlight CodiVirtualText guifg=cyan
let g:codi#virtual_text_prefix = "❯ "

" Git settings
let g:signify_sign_show_count = 0
let g:signify_sign_show_text = 1

" Commentary
nnoremap <leader>\ :Commentary<CR>
vnoremap <leader>\ :Commentary<CR>


" enable tabline
let g:airline#extensions#tabline#enabled = 1
let g:airline#extensions#tabline#left_sep = ''
let g:airline#extensions#tabline#left_alt_sep = ''
let g:airline#extensions#tabline#right_sep = ''
let g:airline#extensions#tabline#right_alt_sep = ''
let g:airline#extensions#tabline#formatter='unique_tail'
" enable powerline fonts
let g:airline_powerline_fonts = 1
let g:airline_left_sep = ''
let g:airline_right_sep = ''

" Switch to your current theme
let g:airline_theme = 'dracula'

" Always show tabs
set showtabline=2

" We don't need to see things like -- INSERT -- anymore
set noshowmode
