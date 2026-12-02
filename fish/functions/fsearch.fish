function fsearch --description "Search file contents with ripgrep, pick a match with fzf"
    if not set -q argv[1]
        echo "usage: fsearch <query> [extra rg options]" >&2
        return 1
    end

    set -l match (rg --hidden --glob '!.git' --line-number --no-heading --smart-case $argv |
        fzf --exit-0 --delimiter=: \
            --preview 'cat -n {1}' \
            --preview-window 'right:60%:+{2}-/2')

    if not set -q match[1]
        return 1
    end

    # shortcut: a filename containing ':' breaks the split; fix with rg --vimgrep + awk if ever hit
    set -l parts (string split -m2 : $match)
    $EDITOR +$parts[2] $parts[1]
end
