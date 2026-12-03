source ./conf.d/web-search.fish

set -x WEB_SEARCH_repo "https://github.com/search?type=repositories&q="
set -x WEB_SEARCH "ignore"
_web_search_load_custom_engines

@test "correctly get url from a custom search when no query is provided" (
    _web_search_get_url repo
) = "https://github.com/search?type=repositories&q="
@test "correctly get url from a custom search when query is provided" (
    _web_search_get_url repo web-search.fish
) = "https://github.com/search?type=repositories&q=web-search.fish"
@test "ignore WEB_SEARCH env var without context suffix" (
    contains -- "" (_web_search_contexts)
) $status -eq 1
@test "pick up custom engines added after initial load without duplicating" (
    set -l before_count (count $_web_search_fish_engines)
    set -x WEB_SEARCH_mdn "https://developer.mozilla.org/en-US/search?q="
    _web_search_load_custom_engines
    set -l after_count (count $_web_search_fish_engines)
    test (math $after_count - $before_count) -eq 2
    and test (_web_search_get_url mdn array) = "https://developer.mozilla.org/en-US/search?q=array"
) $status -eq 0
