# Fish config. Autosuggestions, syntax highlighting and completions are built in, so no plugins.

# PATH. -P: set it here rather than in fish_variables, which isn't in the repo
fish_add_path -P ~/.cargo/bin ~/bin ~/.local/bin # ~/bin is TinyTeX, ahead of the system TeX
fish_add_path -aP /usr/local/go/bin ~/go/bin

# Node: use nvm's default version. Skipped if one is already on PATH, e.g. after `nvm use`
if not string match -q "$HOME/.nvm/*" $PATH
    set -l node (__nvm_default_bin)
    and fish_add_path -P $node
end

set -gx EDITOR nvim

status is-interactive; or exit

set -g fish_greeting

# Abbreviations: expand to the full command when you press Space or Enter
abbr -a v nvim
abbr -a gst git status
abbr -a gd git diff
abbr -a ga git add
abbr -a gc git commit
abbr -a gp git push
abbr -a gl git log --oneline --graph
abbr -a -- - 'cd -'

# Ctrl+R: history, Ctrl+T: insert a file path, Alt+C: cd into a folder below this one
if type -q fzf
    if type -q fdfind # fd's name on Ubuntu. Skips .git and anything in .gitignore
        set -gx FZF_DEFAULT_COMMAND 'fdfind --type f --hidden --exclude .git'
        set -gx FZF_CTRL_T_COMMAND $FZF_DEFAULT_COMMAND
        set -gx FZF_ALT_C_COMMAND 'fdfind --type d --hidden --exclude .git'
    end
    fzf --fish | source
end

# z foo: jump to the most used folder matching "foo". zi: pick from a list
type -q zoxide; and zoxide init fish | source
