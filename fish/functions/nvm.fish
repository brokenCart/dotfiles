# nvm only works in bash, so run it there and bring the PATH it sets back here
function nvm --description 'Node version manager'
    set -l out (mktemp)
    bash -c '. ~/.nvm/nvm.sh; out=$1; shift; nvm "$@"; code=$?; printf %s "$PATH" >"$out"; exit $code' nvm $out $argv
    set -l code $status
    set -l new (cat $out | string split :)
    command rm -f $out
    test -n "$new[1]"; and set -gx PATH $new
    return $code
end
