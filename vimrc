source $VIMRUNTIME/defaults.vim
syntax on
filetype plugin indent on

"Enable Virtual Terminal mode so Windows Terminal receives cursor shape codes
set termguicolors
set background=light

" Exit insert mode with jj
inoremap jj <Esc>

" Hybrid line numbers and free Normal-mode cursor movement
set number
set relativenumber
set virtualedit=all

" Sync y/p directly with the Windows clipboard
set clipboard=unnamed,unnamedplus

" Keep line numbers and ~ black (must stay below set background=light)
highlight LineNr ctermfg=Black guifg=Black
highlight CursorLineNr ctermfg=Black guifg=Black
highlight EndOfBuffer ctermfg=Black guifg=Black
highlight NonText ctermfg=Black guifg=Black

" Blinking underline in Normal/Replace mode, blinking vertical bar in Insert mode
let &t_EI = "\e[3 q"
let &t_SI = "\e[5 q"
let &t_SR = "\e[3 q"
let &t_ti .= "\e[3 q"
let &t_te .= "\e[0 q"

" Re-apply cursor shape right after Vim finishes redrawing on Windows
augroup CursorShape
  autocmd!
  autocmd VimEnter,InsertLeave,CmdlineLeave * call timer_start(0, {-> echoraw("\e[3 q")})
  autocmd InsertEnter * call timer_start(0, {-> echoraw("\e[5 q")})
  autocmd VimLeave * call echoraw("\e[0 q")
augroup END
