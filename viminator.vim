let s:highlightedLineNumber = 1
let s:highlightedStartColumn = 4
let s:highlightLength = 5
highlight InactiveHighlight ctermfg=black ctermbg=green guifg=black guibg=green
highlight ActiveHighlight ctermfg=white ctermbg=red guifg=white guibg=red
let s:keystrokeCount = 0
let s:maxKeystrokeCount = 250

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
	endif
endfunction

function s:Configure()
	set number
endfunction

function s:TrackCursorPosition()
	autocmd! CursorMoved * call s:UpdateHighlight()
endfunction

function s:DisableAllKeys()
	let letters = "a b c d e f g h i j k l m n o p q r s t u v w x y z"
	for key in split(letters, " ")
		execute "nnoremap <silent> " . key . " <Nop>"
	endfor
	for key in split(toupper(letters), " ")
		execute "nnoremap <silent> " . key . " <Nop>"
	endfor

	nnoremap <Up> <Nop>
	nnoremap <Down> <Nop>
	nnoremap <Left> <Nop>
	nnoremap <Right> <Nop>
endfunction

function s:IncrementKeystrokeCount(key)
	let s:keystrokeCount += 1
	call s:Print("Pressed " . a:key . ", keystroke count: " . s:keystrokeCount . "/" . s:maxKeystrokeCount)
	return a:key
endfunction

function s:EnableAndTrackAllowedKeys()
	let allowedKeys = "0 1 2 3 4 5 6 7 8 9 b d D f F g G h j k l w x $"
	for key in split(allowedKeys, " ")
		execute "nnoremap <expr> " . key . " <SID>IncrementKeystrokeCount('" . key . "')"
	endfor
endfunction

function s:Start() 
	call s:Configure()
	call s:SetText()
	call s:SetInactiveHighlight()
	call s:TrackCursorPosition()
	call s:DisableAllKeys()
	call s:EnableAndTrackAllowedKeys()
endfunction

command Viminator call s:Start()
