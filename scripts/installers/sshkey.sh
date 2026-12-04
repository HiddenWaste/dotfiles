#!/usr/bin/env bash
# Usage: ./ghkey.sh          -> main account key (host: github.com)
#        ./ghkey.sh work     -> extra account key (host: github-work)
set -euo pipefail

name="${1:-}"
main="$HOME/.ssh/id_ed25519"
key="$main${name:+_$name}"
host="github.com"
[ -n "$name" ] && host="github-$name"
config="$HOME/.ssh/config"

mkdir -p "$HOME/.ssh"
chmod 700 "$HOME/.ssh"

# Never overwrite an existing key; just reuse it
if [ -f "$key" ]; then
    echo "Key already exists: $key"
else
    ssh-keygen -t ed25519 -f "$key" -C "$(id -un)@$(uname -n)${name:+ ($name)}"
fi

# Pin a host name to one key, so ssh can't offer the other account's key
add_host() {
    if grep -qxF "Host $1" "$config"; then
        echo "'Host $1' already in $config; check it uses $2"
    else
        printf '\nHost %s\n    HostName github.com\n    User git\n    IdentityFile %s\n    IdentitiesOnly yes\n' "$1" "$2" >> "$config"
    fi
}

if [ -n "$name" ]; then
    touch "$config"
    chmod 600 "$config"
    if [ -f "$main" ]; then add_host github.com "$main"; fi
    add_host "$host" "$key"
fi

echo
echo "Add this PUBLIC key to the matching account: https://github.com/settings/ssh/new"
echo
cat "$key.pub"

if command -v wl-copy >/dev/null && wl-copy < "$key.pub" 2>/dev/null; then
    echo
    echo "(copied to clipboard)"
fi

echo
echo "Test:        ssh -T git@$host"
echo "Switch repo: git remote set-url origin git@$host:OWNER/REPO.git"
