" Ivy array-based language documented at https://pkg.go.dev/robpike.io/ivy

if exists('b:current_syntax')
  finish
endif
let s:cpo_save = &cpo
set cpo&vim

let b:current_syntax = 'ivy'

syn keyword ivyOperator abs acos acosh and asin asinh atan atanh box ceil conj
      \ cos cosh count decode div down drop encode fill first flatten flip
      \ floor idiv imag imod in intersect inv iota ivy j last left log max
      \ mdiv min mix mod nand nor not numden or part phase primes print rand
      \ real rho right rot sel sgn sin sinh split sqrt sys take tan tanh text
      \ transp trap union unique up where xor
syn match ivyPuncOperator
      \ "[!&*+,/\\<>?^|@.-]\|[!=]==\?\|[<>]=\|<<\|>>\|,%\|\*\*\|o\."
syn keyword ivyCondition :if :elif :else :end
syn keyword ivyLoop :while

syn match ivyCondition /:\(if\|elif\|else\|end\)/
syn match ivyLoop /:while/
syn match ivyComment /#.*/ contains=@Spell,ivyCommentTodo
syn keyword ivyCommentTodo TODO FIXME XXX TBD contained

syn keyword ivyUnaryOpStart op contained nextgroup=ivyUserOpName skipwhite
syn keyword ivyBinaryOpStart op contained nextgroup=ivyUserOpLhs skipwhite
syn match ivyOpEnd /=/ contained
syn match ivyUserOpLhs /\<\k\+\>/ contained nextgroup=ivyUserOpName skipwhite
syn match ivyUserOpName /\<\k\+\>/ contained nextgroup=ivyUserOpRhs skipwhite
syn match ivyUserOpRhs /\<\k\+\>/ contained nextgroup=ivyOpEnd skipwhite
syn match ivyUserUnaryOp /\<op\(\s\+\k\+\)\{2\}\s*=/ contains=ivyUnaryOpStart
syn match ivyUserBinaryOp /\<op\(\s\+\k\+\)\{3\}\s*=/ contains=ivyBinaryOpStart

syn match ivySpecialCommand
      \ /^\s*)\s*\(help\|base\|clear\|cpu\|debug\|demo\|format\|get\|last\|lib\|maxbits\|maxdigits\|maxstack\|op\|origin\|prec\|prompt\|save\|seed\|timezone\|var\)\>/

syn match ivyEscape "\\x[0-9a-fA-F]\{2\}\|\\u[0-9a-fA-F]\{4\}\|\\."
syn region ivyString matchgroup=Quote start=/"/ skip=/\\\\\|\\"/ end=/"\|$/ contains=@Spell,ivyEscape
syn region ivyString matchgroup=Quote start=/'/ skip=/\\\\\|\\'/ end=/'\|$/ contains=@Spell,ivyEscape

" decimal
syn match ivyNumber /\<\d\+\(_\d\+\)*\([eE][+-]\?\d\+\)\?\>/
syn match ivyNumber /\<\d*\(_\d\+\)*\.?\d\+\(_\d\+\)*\([eE][+-]\?\d\+\)\?\>/
" binary
syn match ivyNumber /\<0[bB]\.\?[0-1]\+\(_[01]\+\)*\([eE][-+]\?\d\+\)\?\>/
syn match ivyNumber /\<0[bB][0-1]\+\(_[0-1]\+\)*\.\([01]\+\(_[01]\+\)*\)\?\([eE][-+]\?\d\+\)\?\>/
" octal
syn match ivyNumber /\<0[oO]\.\?[0-7]\+\(_[0-7]\+\)*\([eE][-+]\?\d\+\)\?\>/
syn match ivyNumber /\<0[oO][0-7]\+\(_[0-7]\+\)*\.\([0-7]\+\(_[0-7]\+\)*\)\?\([eE][-+]\?\d\+\)\?\>/
syn match ivyNumber /\<0[0-7]\+\(_[0-7]\+\)*\(\.\([0-7]\+\(_[0-7]\+\)*\)\?\)\?\([eE][-+]\?\d\+\)\?\>/
" hexadecimal
syn match ivyNumber /\<0[xX]\.\?[0-9a-fA-F]\+\(_[0-9a-fA-F]\+\)*\>/
syn match ivyNumber /\<0[xX][0-9a-fA-F]\+\(_[0-9a-fA-F]\+\)*\.[9-9a-fA-F]\+\(_[0-9a-fA-F]\+\)*\>/
" complex, allows some invalid syntax like 0o9abcj0b123
syn match ivyComplexNumber /\<\([0-9]\|0[bBoOxX]\|\.\)\([._]\?[0-9a-fA-F]\+\)*\([eE][+-]\d\+\)\?j\([0-9]\|0[bBoOxX]\|\.\)\([._]\?[0-9a-fA-F]\+\)*\([eE][+-]\d\+\)\?\>/

hi def link ivyComment        Comment
hi def link ivyCommentTodo    Todo
hi def link ivyEscape         SpecialChar
hi def link ivyString         String
hi def link ivyNumber         Number
hi def link ivyComplexNumber  Number
hi def link ivyOperator       Operator
hi def link ivyPuncOperator   Operator
hi def link ivyCondition      Conditional
hi def link ivyLoop           Repeat
hi def link ivyUnaryOpStart   Operator
hi def link ivyBinaryOpStart  Operator
hi def link ivyOpEnd          Operator
hi def link ivyUserOpName     Function
hi def link ivyUserOpLhs      Define
hi def link ivyUserOpRhs      Define
hi def link ivySpecialCommand Special

let &cpo = s:cpo_save
unlet s:cpo_save
