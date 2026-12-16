call plug#begin()
Plug 'johnstef99/vim-nerdtree-syntax-highlight'
Plug 'nvim-treesitter/nvim-treesitter', {'do': ':TSUpdate'} "telescope preview
"languages icons
Plug 'ryanoasis/vim-devicons'
"Git signs in directories
Plug 'preservim/nerdtree' |
            \ Plug 'Xuyuanp/nerdtree-git-plugin'
Plug 'ThePrimeagen/vim-be-good' "Game for learning vim
Plug 'mhartington/oceanic-next' "theme
Plug 'preservim/nerdtree' "arbol de directorios
Plug 'mattn/emmet-vim'
Plug 'dense-analysis/ale'
Plug 'mfussenegger/nvim-dap'
Plug 'Yggdroot/indentLine'
Plug 'itchyny/lightline.vim'
Plug 'haya14busa/incsearch.vim' "Busca coincidencias
Plug 'morhetz/gruvbox' "theme
""go plugin
Plug 'fatih/vim-go', { 'do': ':GoUpdateBinaries' } 
Plug 'SirVer/ultisnips'
Plug 'tpope/vim-fugitive'
Plug 'MunifTanjim/nui.nvim'
Plug 'nvim-lua/plenary.nvim'
Plug 'nvim-telescope/telescope-fzf-native.nvim', { 'do': 'cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release && cmake --build build --config Release && cmake --install build --prefix build' } "for improving sorting performance telescope
Plug 'nvim-telescope/telescope.nvim', { 'tag': '0.1.8' }
"Buscador de archivos, buffers, lineas
Plug 'ctrlpvim/ctrlp.vim'

"Git show lines
Plug 'airblade/vim-gitgutter'
"deepseek
Plug 'yetone/avante.nvim', { 'branch': 'main', 'do': 'make' }
"copilot

"Javascript plugins

Plug 'neoclide/coc.nvim', {'branch': 'release'} " this is for auto complete, prettier and tslinting

Plug 'jiangmiao/auto-pairs' "this will auto close ( [ {

Plug 'uarun/vim-protobuf'

call plug#end()

autocmd! User avante.nvim
lua << EOF
require('avante').setup({
  provider = "ollama",        -- Provider por defecto
  providers = {
    ollama = {
      model = "SyntacticLuster/DeepSeek-Coder-V2-Lite",
      is_env_set = require("avante.providers.ollama").check_endpoint_alive,
      },
    },
})

EOF


"gitgutter every 250 ms, the file is update with the added lines
"set updatetime=100
let g:gitgutter_set_sign_backgrounds = 1
let g:gitgutter_log=1

"color de modos lightline
let g:lightline = {
	      \ 'colorscheme': 'deus',
      \}


"Theme
let g:gruvbox_contrast_dark='medium'

set termguicolors
let g:gruvbox_italic = 1
let g:gruvbox_bold = 1
colorscheme gruvbox
"Transparent background
autocmd VimEnter * hi Normal ctermbg=NONE guibg=NONE


"Icons
autocmd FileType nerdtree syntax match hideBracketsInNerdTree "\]" contained conceal containedin=ALL
let g:WebDevIconsNerdTreeAfterGlyphPadding = ' '

"Highlight line
highlight CursorLine cterm=NONE ctermbg=NONE ctermfg=NONE guibg=NONE guifg=NONE
set cursorline

syntax on
set number
let &fcs='eob: '

"No show original status bar
set noshowmode

"copy paste between clipboards
set clipboard+=unnamedplus

nnoremap <leader>n :NERDTreeFocus<CR>
nnoremap <C-n> :NERDTree<CR>
nnoremap <C-t> :NERDTreeToggle<CR>
nnoremap <C-f> :NERDTreeFind<CR>

" Exit Vim if NERDTree is the only window left.
autocmd BufEnter * if tabpagenr('$') == 1 && winnr('$') == 1 && exists('b:NERDTree') && b:NERDTree.isTabTree() |
			\ quit | endif

" Start NERDTree and leave the cursor in it.
autocmd VimEnter * NERDTree

" Start NERDTree and put the cursor back in the other window.
autocmd VimEnter * NERDTree | wincmd p

"cambiar las flechas de nerdtree
let g:NERDTreeDirArrowExpandable = '▸'
let g:NERDTreeDirArrowCollapsible = '▾'


"Semshi configuration

"nmap <silent> <leader>rr :Semshi rename<CR>

"nmap <silent> <Tab> :Semshi goto name next<CR>
"nmap <silent> <S-Tab> :Semshi goto name prev<CR>

"nmap <silent> <leader>c :Semshi goto class next<CR>
"nmap <silent> <leader>C :Semshi goto class prev<CR>

"nmap <silent> <leader>f :Semshi goto function next<CR>
"nmap <silent> <leader>F :Semshi goto function prev<CR>

"nmap <silent> <leader>gu :Semshi goto unresolved first<CR>
"nmap <silent> <leader>gp :Semshi goto parameterUnused first<CR>

"nmap <silent> <leader>ee :Semshi error<CR>
"nmap <silent> <leader>ge :Semshi goto error<CR>

" IndentLine
let g:indentLine_defaultGroup = 'SpecialKey'
let g:indentLine_bgcolor_term = 202
let g:indentLine_bgcolor_gui = '#FF5F00'
let g:indentLine_char = '|'

" Maps requeridos
map /  <Plug>(incsearch-forward)
map ?  <Plug>(incsearch-backward)

" Quitar resaltado luego de buscar
let g:incsearch#auto_nohlsearch = 1


"cambia mapeo de teclas para abrir ctrlp

" When invoked without an explicit starting directory, CtrlP will set its
" local working directory according to this variable
let g:ctrlp_working_path_mode='ra'

"If none of the default markers (.git .hg .svn .bzr _darcs) are present in a projec
"let g:ctrlp_root_markers = ['pom.xml', '.p4ignore', 'main.py']

let g:coc_global_extensions = ['coc-pyright', 'coc-tslint-plugin', 'coc-tsserver', 'coc-css', 'coc-html', 'coc-json', 'coc-prettier', 'coc-omnisharp', 'coc-go' ]  " list of CoC extensions needed

let g:completion = 'true'

inoremap <silent><expr> <CR> coc#pum#visible() ? coc#pum#confirm() : "\<CR>"

"NerdTREE syntax
let g:WebDevIconsDisableDefaultFolderSymbolColorFromNERDTreeDir = 1
let g:WebDevIconsDisableDefaultFileSymbolColorFromNERDTreeFile = 1
"Go
" disable vim-go :GoDef short cut (gd)
" this is handled by LanguageClient [LC]
let g:go_diagnostics_enabled = 0
let g:go_metalinter_enabled = []
let g:go_jump_to_error = 0
let g:go_fmt_command = "gofmt"
let g:go_fmt_command = "goimports"
let g:go_auto_sameids = 0
"Syntax highlight go
let g:go_highlight_types = 1
let g:go_highlight_fields = 1
let g:go_highlight_functions = 1
let g:go_highlight_function_calls = 1
let g:go_highlight_operators = 1
let g:go_highlight_extra_types = 1
let g:go_highlight_build_constraints = 1
let g:go_highlight_generate_tags = 1

let g:go_def_mapping_enabled = 0
let g:go_def_mode='gopls'
let g:go_info_mode='gopls'

"remap leader key
let mapleader = ","

"python provider 
let g:python3_host_prog = '/usr/bin/python'

"autoformat python



"coc for go

nmap <silent> gr <Plug>(coc-references)
nmap <silent> gi <Plug>(coc-implementation)
nmap <silent> rn <Plug>(coc-rename)

" Find files using Telescope command-line sugar.
nnoremap <leader>ff <cmd>Telescope find_files<cr>
nnoremap <leader>fg <cmd>Telescope live_grep<cr>
nnoremap <leader>fb <cmd>Telescope buffers<cr>
nnoremap <leader>fh <cmd>Telescope help_tags<cr>
