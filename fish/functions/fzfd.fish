# change directory fzf
function fzfd
    if test (count $argv) -eq 1
        set base_dir (realpath $argv[1])
    else
        set base_dir (realpath ~)
    end

    set target_dir (find $base_dir -type d 2>/dev/null | fzf)

    if test -n "$target_dir"
        echo "Changing directory: $target_dir"
        cd "$target_dir"
    end
end

