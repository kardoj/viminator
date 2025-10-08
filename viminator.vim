let s:highlightedLineNumber = 1
let s:highlightedStartColumn = 4
let s:highlightLength = 5
highlight InactiveHighlight ctermfg=black ctermbg=green guifg=black guibg=green
highlight ActiveHighlight ctermfg=white ctermbg=red guifg=white guibg=red

function s:SetText()
	call setline(1, ["Lorem ipsum dolor sit amet,", "consectetuer adipiscing elit.", "Aenean commodo ligula eget dolor.", "Aenean massa. Cum sociis natoque", "penatibus et magnis dis parturient", "montes, nascetur ridculus mus."])
endfunction

function s:Print(message)
	echo a:message
endfunction

function s:SetInactiveHighlight()
	call matchaddpos("InactiveHighlight", [[s:highlightedLineNumber, s:highlightedStartColumn, s:highlightLength]])
endfunction

function s:SetActiveHighlight()
	call matchaddpos("ActiveHighlight", [[s:highlightedLineNumber, s:highlightedStartColumn, s:highlightLength]])
endfunction

function s:UpdateHighlight()
	let [line, column] = getpos(".")[1:2]
	call clearmatches()
	if line == s:highlightedLineNumber && (column >= s:highlightedStartColumn && column < s:highlightedStartColumn + s:highlightLength)
		call s:SetActiveHighlight()
		call s:Print("On target!")
	else
		call s:SetInactiveHighlight()
		call s:Print("")
	endif
endfunction

function s:Configure()
	set number
endfunction

function s:TrackCursorPosition()
	autocmd! CursorMoved * call s:UpdateHighlight()
endfunction

function s:DisableAllLetterKeys()
	let letters = "a b c d e f g h i j k l m n o p q r s t u v w x y z"
	for key in split(letters, " ")
		execute "nnoremap <silent> " . key . " <Nop>"
	endfor
	for key in split(toupper(letters), " ")
		execute "nnoremap <silent> " . key . " <Nop>"
	endfor
endfunction

function s:EnableAllMovesAndDeletes()
	silent! nunmap g
	silent! nunmap G
	silent! nunmap h
	silent! nunmap j
	silent! nunmap k
	silent! nunmap l

	silent! nunmap x
	silent! nunmap d
	silent! nunmap D

	nnoremap <silent> x x
	nnoremap <silent> dd dd 
	nnoremap <silent> dw dw
	nnoremap <silent> d$ d$
	nnoremap <silent> d0 d0
	nnoremap <silent> D D
endfunction

function s:Start() 
	call s:Configure()
	call s:SetText()
	call s:SetInactiveHighlight()
	call s:TrackCursorPosition()
	call s:DisableAllLetterKeys()
	call s:EnableAllMovesAndDeletes()
endfunction

command Viminator call s:Start()
