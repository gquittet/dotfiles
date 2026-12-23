function gcommit
    opencode run --agent build --archived \
        -m opencode/deepseek-v4.1-flash-free \
        --format json \
        "Load the `commit` skill and follow it. Optional Git commit or range: $argv" |
        jq -er 'select(.type == "text") | .part.text'
    return (math "max($pipestatus[1], $pipestatus[2])")
end
