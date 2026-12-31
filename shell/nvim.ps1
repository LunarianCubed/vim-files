Set-Alias vim nvim
Set-Alias vi nvim
function vimdiff { nvim -d @args }
$env:EDITOR = 'nvim'
$env:VISUAL = 'nvim'
