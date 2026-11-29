" Ivy array-based language documented at https://pkg.go.dev/robpike.io/ivy

if exists('b:did_ftplugin')
  finish
endif
let b:did_ftplugin = 1
let s:cpo_save = &cpo
set cpo&vim

setlocal comments=b:#
setlocal commentstring=#\ %s
setlocal cinkeys-=0#
setlocal indentkeys-=0#
" avoid needing double backslashes
let &l:define = '^op\>\(\s\+\k\+\)\?\s\+\ze\k\+\s\+\k\+\s*='

let b:matchit_words = '\:if\>:\:elif\>:\:else\>:\:end\>,\:while\>:\:end\>'

let b:undo_ftplugin =
      \ 'setlocal comments< commentstring< cinkeys< indentkeys< define<'

let &cpo = s:cpo_save
unlet s:cpo_save
