# Sort git branches chronologically, show only those with a commit in the last month
unalias gb 2>/dev/null
gb() {
  git for-each-ref --sort=-committerdate refs/heads/ --color=always \
    --format='%(committerdate:unix) %(HEAD) %(color:yellow)%(refname:short)%(color:reset) - %(color:red)%(objectname:short)%(color:reset) - %(contents:subject) - %(authorname) (%(color:green)%(committerdate:relative)%(color:reset))' |
    awk -v cutoff="$(date -d '1 month ago' +%s)" '$1 < cutoff { exit } { sub(/^[0-9]+ /, ""); print }'
}

# Open files from terminal
alias o='xdg-open'

# Common ls args
alias ll='ls -lgGh --group-directories-first'
alias la='ls -lAh --group-directories-first'
alias lb='ls -1sSh --group-directories-first --block-size="1K"'
alias l='ls -1s --group-directories-first'

alias gm=$HOME/v8/v8/tools/dev/gm.py
alias um='git pull upstream master'
