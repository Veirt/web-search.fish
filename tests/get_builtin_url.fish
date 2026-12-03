source ./conf.d/web-search.fish
source ./functions/web-search.fish

@test "correctly get url when no query is provided" (_web_search_get_url google) = "https://www.google.com/search?q="
@test "correctly get url when query is provided" (_web_search_get_url google hello world) = "https://www.google.com/search?q=hello world"
@test "get url of non-existing context" (_web_search_get_url unexisting) $status -eq 1
@test "get url when query starts with dash" (_web_search_get_url google -fish) = "https://www.google.com/search?q=-fish"
@test "get url when context starts with dash" (_web_search_get_url -h) $status -eq 1
@test "get url when no arguments are provided" (_web_search_get_url) $status -eq 1
@test "web-search fails with usage when no arguments are provided" (web-search 2>/dev/null) $status -eq 1
@test "synced upstream contexts resolve properly" (
    _web_search_get_url pypi fishtape
) = "https://pypi.org/search/?q=fishtape"
@test "synced short contexts resolve properly" (
    _web_search_get_url ddg fish shell
) = "https://www.duckduckgo.com/?q=fish shell"
@test "developer and package contexts resolve properly" (
    test (_web_search_get_url mdn array) = "https://developer.mozilla.org/en-US/search?q=array"
    and test (_web_search_get_url nuget newtonsoft) = "https://www.nuget.org/packages?q=newtonsoft"
    and test (_web_search_get_url huggingface llama) = "https://huggingface.co/search/full-text?q=llama"
    and test (_web_search_get_url codeberg fish) = "https://codeberg.org/explore/repos?q=fish"
    and test (_web_search_get_url kagi fish) = "https://kagi.com/search?q=fish"
    and test (_web_search_get_url repology neovim) = "https://repology.org/projects/?search=neovim"
    and test (_web_search_get_url imdb matrix) = "https://www.imdb.com/find/?q=matrix"
) $status -eq 0
