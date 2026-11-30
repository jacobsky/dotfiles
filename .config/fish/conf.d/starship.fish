# Starship prompt (install with: curl -sS https://starship.rs/install.sh | sh)
starship init fish | source

# minimal prompt function used when context hasn't changed
function _minimal_prompt
    set -l status_color green
    if test $argv[1] -ne 0
        set status_color red
    end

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
            set_color $status_color
            echo -n "❯ "
    end
    set_color normal
end

# Wrap Starship's fish_prompt to render the full header when state or vi-mode changes
function _init_smart_starship --on-event fish_prompt
    functions -e _init_smart_starship
    functions -e _starship_full_prompt
    functions -c fish_prompt _starship_full_prompt

    function fish_prompt
        set -l last_status $status

        set -l jj_rev ""
        if test -d .jj; or jj root >/dev/null 2>&1
            set jj_rev (jj log -r @ --no-graph -T 'change_id.short() ++ bookmarks' 2>/dev/null)
        end
        set -l job_count (count (jobs))
        set -l current_state "$PWD|$jj_rev|$job_count|$fish_bind_mode"

        if test "$current_state" = "$_last_prompt_state"
            _minimal_prompt $last_status
        else
            set -g _last_prompt_state "$current_state"
            fish -c "exit $last_status" 2>/dev/null
            _starship_full_prompt
        end
    end
end
