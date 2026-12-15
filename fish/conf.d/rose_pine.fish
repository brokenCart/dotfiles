# Rosé Pine colors for the command line and fzf
status is-interactive; or exit

set -g fish_color_normal e0def4
set -g fish_color_command c4a7e7
set -g fish_color_keyword 9ccfd8
set -g fish_color_param e0def4
set -g fish_color_option ebbcba
set -g fish_color_quote f6c177
set -g fish_color_redirection 31748f
set -g fish_color_operator 31748f
set -g fish_color_end 908caa
set -g fish_color_escape ebbcba
set -g fish_color_error eb6f92
set -g fish_color_comment 6e6a86
set -g fish_color_autosuggestion 6e6a86
set -g fish_color_valid_path --underline
set -g fish_color_search_match --background=403d52
set -g fish_color_selection --background=403d52
set -g fish_pager_color_prefix c4a7e7 --bold
set -g fish_pager_color_completion e0def4
set -g fish_pager_color_description 6e6a86
set -g fish_pager_color_progress f6c177
set -g fish_pager_color_selected_background --background=403d52

set -gx FZF_DEFAULT_OPTS '--color=fg:#908caa,hl:#ebbcba,fg+:#e0def4,bg+:#26233a,hl+:#ebbcba,gutter:-1
--color=border:#403d52,header:#31748f,info:#9ccfd8,pointer:#c4a7e7,marker:#eb6f92,prompt:#908caa'
