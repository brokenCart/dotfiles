# ~/dotfiles main* 12s ❯    (❯ turns red if the last command failed)
function fish_prompt
    set -l last $status
    set -l took $CMD_DURATION
    set -g __fish_git_prompt_showdirtystate 1
    set -g __fish_git_prompt_char_dirtystate '*'

    set -q SSH_TTY; and echo -ns (set_color 908caa) $USER@$hostname ' '
    echo -ns (set_color 9ccfd8) (prompt_pwd) (set_color c4a7e7) (fish_git_prompt ' %s')
    test "$took" -ge 5000 2>/dev/null; and echo -ns (set_color f6c177) ' ' (math -s0 $took / 1000)s

    test $last -eq 0; and set_color 31748f; or set_color eb6f92
    echo -ns ' ❯ ' (set_color normal)
end
