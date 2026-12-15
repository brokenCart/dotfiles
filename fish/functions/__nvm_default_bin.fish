# Print the bin folder of nvm's default Node, without the cost of loading nvm.
# Falls back to the newest installed version if the default isn't set or isn't installed
function __nvm_default_bin
    set -q NVM_DIR; or set -l NVM_DIR ~/.nvm
    set -l want default
    # Aliases can point to other aliases: default -> lts/* -> lts/name -> v1.2.3
    for i in (seq 5)
        test -f "$NVM_DIR/alias/$want"; or break
        read want <"$NVM_DIR/alias/$want"
    end
    test "$want" = system; and return 1

    set -l all $NVM_DIR/versions/node/*/bin
    set -q all[1]; or return 1
    set -l v (string replace -r '^v?' v -- $want)
    # The trailing / and . keep 2 from matching v22
    set -l found (string match -- "$NVM_DIR/versions/node/$v/bin" $all; or string match -- "$NVM_DIR/versions/node/$v.*/bin" $all)
    set -q found[1]; and echo $found[-1]; or echo $all[-1]
end
