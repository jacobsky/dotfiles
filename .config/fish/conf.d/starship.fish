set -e _last_prompt_state
set -e _last_bg_pid

starship init fish | source

function _set_status
    return $argv[1]
end

function _invalidate_prompt_on_job_exit --on-event fish_job_exit
    set -e _last_prompt_state
end

function _minimal_prompt
    set -l last_status $argv[1]
    set -l stopped_count $argv[2]
    set -l running_count $argv[3]
    set -l total_jobs (math $stopped_count + $running_count)

    if test $stopped_count -gt 0
        set_color --bold yellow
        echo -n "✦ $stopped_count "
        set_color normal
    end

    if test $running_count -gt 0
        set_color --dim yellow
        echo -n "⚙ $running_count "
        set_color normal
    end

    set -l status_color green
    if test $last_status -ne 0
        set status_color red
    end

    if test "$fish_key_bindings" = fish_vi_key_bindings
        switch $fish_bind_mode
            case default
                set_color --bold yellow
                echo -n "N ❮ "
            case visual
                set_color --bold cyan
                echo -n "V ❮ "
            case replace_one replace
                set_color --bold purple
                echo -n "R ❮ "
            case '*'
                set_color --bold $status_color
                echo -n "❯ "
        end
    else
        set_color --bold $status_color
        echo -n "❯ "
    end
    set_color normal
end

function _init_smart_starship --on-event fish_prompt
    functions -e _init_smart_starship
    functions -e _starship_full_prompt
    functions -c fish_prompt _starship_full_prompt

    function fish_prompt
        set -l last_status $status

        set -l job_lines (jobs 2>/dev/null)
        set -l stopped_count (count (string match -r '\bstopped\b' -- $job_lines))
        set -l running_count (count (string match -r '\brunning\b' -- $job_lines))

        if contains -- $last_status 146 148; and test $stopped_count -eq 0
            set stopped_count 1
        end

        if test -n "$last_pid"; and test "$last_pid" != "$_last_bg_pid"
            set -g _last_bg_pid "$last_pid"
            if test $running_count -eq 0
                set running_count 1
            end
        end

        set -gx _stopped_jobs $stopped_count
        set -gx _running_jobs $running_count

        set -l jj_info (jj-starship 2>/dev/null)
        set -l current_state "$PWD|$jj_info|$stopped_count:$running_count|$fish_bind_mode"

        if test "$current_state" = "$_last_prompt_state"
            _minimal_prompt $last_status $stopped_count $running_count
        else
            set -g _last_prompt_state "$current_state"
            _set_status $last_status
            _starship_full_prompt
        end
    end
end
