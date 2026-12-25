#!/bin/sh
# One-line installer for the TAS (Text & Speech) skill.
# Usage:
#   curl -fsSL https://raw.githubusercontent.com/nayem-48ai/TAS/main/install.sh | sh
#   curl -fsSL https://raw.githubusercontent.com/nayem-48ai/TAS/main/install.sh | sh -s -- ~/.claude/skills
set -eu

REPO_URL="https://github.com/nayem-48ai/TAS.git"
TAR_URL="https://github.com/nayem-48ai/TAS/archive/refs/heads/main.tar.gz"

TMP_DIR=$(mktemp -d 2>/dev/null || python3 -c "import tempfile; print(tempfile.mkdtemp())")
trap 'rm -rf "$TMP_DIR"' EXIT

echo "Fetching TAS skill..."
SRC_SKILL=""
if command -v git >/dev/null 2>&1 && git clone --depth 1 -q "$REPO_URL" "$TMP_DIR/TAS" 2>/dev/null; then
    SRC_SKILL="$TMP_DIR/TAS/skills/tas"
elif command -v curl >/dev/null 2>&1; then
    curl -fsSL "$TAR_URL" | tar xz -C "$TMP_DIR"
    SRC_SKILL="$TMP_DIR/TAS-main/skills/tas"
elif command -v python3 >/dev/null 2>&1; then
    python3 - <<PYEOF
import tarfile, urllib.request
tar_path = "$TMP_DIR/tas.tar.gz"
urllib.request.urlretrieve("$TAR_URL", tar_path)
with tarfile.open(tar_path, "r:gz") as tf:
    tf.extractall("$TMP_DIR")
PYEOF
    SRC_SKILL="$TMP_DIR/TAS-main/skills/tas"
else
    echo "error: need git, curl, or python3 to download TAS." >&2
    exit 1
fi

if [ ! -f "$SRC_SKILL/scripts/tas.py" ]; then
    echo "error: downloaded archive missing skills/tas/scripts/tas.py" >&2
    exit 1
fi

TARGETS=""
if [ -n "${1:-}" ]; then
    TARGETS="$1"
elif [ -n "${TAS_SKILL_DIR:-}" ]; then
    TARGETS="$TAS_SKILL_DIR"
else
    for d in \
        "$HOME/.config/opencode/skills" \
        "$HOME/.claude/skills" \
        "$HOME/.agents/skills" \
        "$HOME/.codex/skills" \
        "$HOME/.cursor/skills" \
        "$HOME/.gemini/skills"
    do
        parent=$(dirname "$d")
        if [ -d "$d" ] || [ -d "$parent" ]; then
            TARGETS="$TARGETS $d"
        fi
    done
    if [ -z "$TARGETS" ]; then
        TARGETS="$HOME/.config/opencode/skills $HOME/.agents/skills"
    fi
fi

INSTALLED_ANY=""
for dir in $TARGETS; do
    mkdir -p "$dir"
    rm -rf "$dir/tas"
    cp -R "$SRC_SKILL" "$dir/tas"
    INSTALLED_ANY="$dir/tas"
    echo "Installed -> $dir/tas"
done

if command -v python3 >/dev/null 2>&1 && [ -n "$INSTALLED_ANY" ]; then
    python3 "$INSTALLED_ANY/scripts/tas.py" --version
fi
echo "Done! Skill name: tas"
