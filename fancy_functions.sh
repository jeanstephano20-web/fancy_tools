gco() {
    if [ -z "$1" ]; then
        echo "Usage: gco 'message'"
        return 1
    fi

    if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
        echo "Pas un dépôt git"
        return 1
    fi

    branch=$(git branch --show-current)
    git commit -m "[$branch] $1"
}

