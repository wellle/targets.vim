set nocompatible
set runtimepath+=../
source ../plugin/targets.vim
for n in [0, 2, 4, 8]
    let original = "L = '" . repeat(nr2char(92), n) . "'"
    call setline(1, [original, "next = 'untouched'"])
    call cursor(1, 7)
    normal di'
    call assert_equal(["L = ''", "next = 'untouched'"], getline(1, 2), 'escape count ' . n)
endfor
for n in [1, 3, 5]
    let original = "L = 'a" . repeat(nr2char(92), n) . "'b'"
    call setline(1, [original, "next = 'untouched'"])
    call cursor(1, 7)
    normal di'
    call assert_equal(["L = ''", "next = 'untouched'"], getline(1, 2), 'escape count ' . n)
endfor
if v:version >= 704
    let pattern = targets#sources#quote#new({'d': "'"}).args.delimiter
    let escapes = repeat(nr2char(92), 50000)
    call assert_equal(strlen(escapes), match(escapes . "'", pattern), 'long escape run')
endif
if len(v:errors)
    for error in v:errors
        echomsg error
    endfor
    cquit 1
endif
qa!
