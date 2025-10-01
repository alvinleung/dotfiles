function tmux-sessionizer

    if test (count $argv) -eq 1
        set selected $argv[1]
    else
        set exclude_list node_modules src types public assets common images src
        set pattern (string join '|' $exclude_list)

        set proj_results (find ~/projects -mindepth 1 -maxdepth 3 -type d | grep -Ev "$pattern" | grep -vE '/\.[^/]+(/|$)')
        set config_results (find ~/.config ~/notes -maxdepth 1 -type d)

        # Print each path on its own line and pipe into awk and fzf
        set selected (printf '%s\n' $proj_results $config_results | awk '!seen[$0]++' | fzf)
    end

    if test -z "$selected"
        return 0
    end

    echo $selected

    set selected_name (basename "$selected" | tr . _)
    set tmux_running (pgrep tmux)

    if test -z "$tmux" -a -z "$tmux_running"
        tmux new-session -s $selected_name -c $selected
        return 0
    end

    if not tmux has-session -t $selected_name >/dev/null 2>&1
        tmux new-session -ds $selected_name -c $selected
    end
    
    # switch to the session
    if test -z "$TMUX"
        tmux attach-session -t $selected_name
    else
        tmux switch-client -t $selected_name
    end
end

