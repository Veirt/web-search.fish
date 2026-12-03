source ./conf.d/web-search.fish

@test "_web_search_fish_engines should be even" (
    math (count $_web_search_fish_engines) % 2
) -eq 0

@test "_web_search_fish_engines contexts should be unique" (
    set -l keys
    for i in (seq 1 2 (count $_web_search_fish_engines))
        set -a keys $_web_search_fish_engines[$i]
    end
    test (count $keys) -eq (count (printf '%s\n' $keys | sort -u))
) $status -eq 0
