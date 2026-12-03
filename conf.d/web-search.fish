# loading custom engines won't work here. conf.d/*.fish is sourced before the config.fish
set -g _web_search_fish_engines \
    google 'https://www.google.com/search?q=' \
    youtube "https://www.youtube.com/results?search_query=" \
    bing "https://www.bing.com/search?q=" \
    yahoo "https://search.yahoo.com/search?p=" \
    duckduckgo "https://www.duckduckgo.com/?q=" \
    startpage "https://www.startpage.com/do/search?q=" \
    yandex "https://yandex.ru/yandsearch?text=" \
    github "https://github.com/search?q=" \
    baidu "https://www.baidu.com/s?wd=" \
    ecosia "https://www.ecosia.org/search?q=" \
    goodreads "https://www.goodreads.com/search?q=" \
    qwant "https://www.qwant.com/?q=" \
    givero "https://www.givero.com/search?q=" \
    stackoverflow "https://stackoverflow.com/search?q=" \
    wolframalpha "https://www.wolframalpha.com/input/?i=" \
    archive "https://web.archive.org/web/*/" \
    scholar "https://scholar.google.com/scholar?q=" \
    nixpkgs "https://search.nixos.org/packages?query=" \
    nixoptions "https://search.nixos.org/options?query=" \
    aur "https://aur.archlinux.org/packages?O=0&K=" \
    gpo "https://gpo.zugaina.org/Search?search=" \
    searx "https://searx.org/search?q=" \
    brave "https://search.brave.com/search?q=" \
    urbandict "https://www.urbandictionary.com/define.php?term=" \
    deepl "https://www.deepl.com/translator#auto/auto/" \
    dockerhub "https://hub.docker.com/search?q=" \
    gems "https://rubygems.org/search?query=" \
    npmpkg 	"https://www.npmjs.com/search?q=" \
    packagist 	"https://packagist.org/?query=" \
    gopkg 	"https://pkg.go.dev/search?m=package&q=" \
    maven "https://central.sonatype.com/search?q=" \
    pypi "https://pypi.org/search/?q=" \
    archwiki "https://wiki.archlinux.org/index.php?search=" \
    wikipedia "https://en.wikipedia.org/w/index.php?search=" \
    chatgpt "https://chatgpt.com/?q=" \
    claudeai "https://claude.ai/new?q=" \
    grok "https://grok.com/?q=" \
    reddit "https://www.reddit.com/search/?q=" \
    ppai "https://www.perplexity.ai/search/new?q=" \
    rscrate "https://crates.io/search?q=" \
    rsdoc "https://docs.rs/releases/search?query=" \
    brs "https://search.brave.com/search?q=" \
    ddg "https://www.duckduckgo.com/?q=" \
    sp "https://www.startpage.com/do/search?q=" \
    mdn "https://developer.mozilla.org/en-US/search?q=" \
    devdocs "https://devdocs.io/#q=" \
    caniuse "https://caniuse.com/?search=" \
    archman "https://man.archlinux.org/search?q=" \
    gitlab "https://gitlab.com/explore/projects?name=" \
    nuget "https://www.nuget.org/packages?q=" \
    pubdev "https://pub.dev/packages?q=" \
    hex "https://hex.pm/packages?search=" \
    hackage "https://hackage.haskell.org/packages/search?terms=" \
    flathub "https://flathub.org/apps/search?q=" \
    huggingface "https://huggingface.co/search/full-text?q=" \
    codeberg "https://codeberg.org/explore/repos?q=" \
    kagi "https://kagi.com/search?q=" \
    repology "https://repology.org/projects/?search=" \
    imdb "https://www.imdb.com/find/?q="


# the variable that prevent custom engines being loaded multiple times
set -g _web_search_fish_custom_loaded 0

function _web_search_get_url
    if test (count $argv) -eq 0
        return 1
    end

    set -l context_idx (contains -i -- $argv[1] $_web_search_fish_engines)
    if not test -n "$context_idx"; or test (math $context_idx % 2) -ne 1
        return 1
    end

    set -l url $_web_search_fish_engines[(math $context_idx + 1)] # + 1 in this case to get the url

    if test (count $argv) -ge 2
        set query (string escape --style=url -- $argv[2..-1])
    else
        set query ''
    end

    echo "$url$query"
end

function _web_search_get_open_cmd
    switch (uname)
        case Linux '*BSD' DragonFly
            if type -q xdg-open
                echo "nohup xdg-open"
            else if type -q wslview
                echo "wslview"
            end
        case Darwin
            echo "open"
    end
end

function _web_search_load_custom_engines
    for var in (set -nx)
        if string match -q 'WEB_SEARCH_*' -- $var
            set -l context (string sub -s 12 -- $var)
            if test -n "$context"; and not contains -- $context $_web_search_fish_engines
                set -a _web_search_fish_engines $context $$var
            end
        end
    end
    set -g _web_search_fish_custom_loaded 1
end

function _web_search_contexts
    set -l contexts
    for i in (seq 1 2 (count $_web_search_fish_engines))
        set -a contexts $_web_search_fish_engines[$i]
    end
    for var in (set -nx)
        if string match -q 'WEB_SEARCH_*' -- $var
            set -l context (string sub -s 12 -- $var)
            if test -n "$context"; and not contains -- $context $contexts
                set -a contexts $context
            end
        end
    end
    printf '%s\n' $contexts
end
