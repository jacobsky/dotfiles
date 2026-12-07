function fg --description "Smart fg with fzf picker for multiple jobs"
    if test (count $argv) -gt 0
        builtin fg $argv
        return
    end

    set -l pids (jobs --pid)
    set -l job_count (count $pids)

    if test $job_count -eq 0
        echo "fg: no current jobs"
        return 1
    else if test $job_count -eq 1
        builtin fg
    else
        set -l pid (jobs | tail -n +2 | fzf --height=20% --layout=reverse --border=none --prompt="fg > " | awk '{print $2}')
        if test -n "$pid"
            builtin fg $pid
        end
    end
end
