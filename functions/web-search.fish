function web-search -d "Search on the web"
    if test (count $argv) -eq 0
        echo "Usage: web-search <context> [query...]" >&2
        return 1
    end

    _web_search_load_custom_engines

    set -l url (_web_search_get_url $argv)
    if test $status -eq 1
        echo "'$argv[1]' is not supported."
        return 1
    end

    set -l open_cmd (string split ' ' -- (_web_search_get_open_cmd))
    if test (count $open_cmd) -eq 0
        echo "Unsupported platform or missing opener." >&2
        return 1
    end

    $open_cmd $url &>/dev/null &
    disown &>/dev/null
    return 0
end
