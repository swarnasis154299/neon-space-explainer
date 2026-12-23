#!/usr/bin/env bash
# Scaffold a new neon space explainer in the project that holds this skill.
#   bash .claude/skills/neon-space-explainer/template/new_project.sh <name>
# Optional: NODE_MODULES=/path/to/node_modules reuses an existing install instead of running `npm install`.
set -e
NAME=$1
[ -n "$NAME" ] || { echo "usage: new_project.sh <name>"; exit 1; }
ROOT="$(cd "$(dirname "$0")/../../../.." && pwd)"   # the folder that contains .claude/
TPL="$(cd "$(dirname "$0")" && pwd)"
DEST="$ROOT/$NAME"
[ -e "$DEST" ] && { echo "$DEST already exists"; exit 1; }
mkdir -p "$DEST"/{refs,public,renders,previews,contact-sheets}
cp -r "$TPL/src" "$TPL/scripts" "$TPL/tsconfig.json" "$TPL/remotion.config.ts" "$DEST/"
# keep every Remotion package on the same version
cat > "$DEST/package.json" <<JSON
{
  "name": "$NAME",
  "version": "1.0.0",
  "private": true,
  "license": "UNLICENSED",
  "type": "module",
  "scripts": {
    "dev": "remotion studio",
    "score": "node scripts/render-audio.ts",
    "render": "remotion render src/index.ts Final renders/$NAME.mp4",
    "lint": "tsc -p ."
  },
  "dependencies": {
    "@remotion/bundler": "4.0.551",
    "@remotion/cli": "4.0.551",
    "@remotion/google-fonts": "4.0.551",
    "@remotion/media": "4.0.551",
    "@remotion/renderer": "4.0.551",
    "node-web-audio-api": "^2.3.0",
    "react": "^19.0.0",
    "react-dom": "^19.0.0",
    "remotion": "4.0.551"
  },
  "devDependencies": {
    "@types/react": "^19.0.0",
    "typescript": "^5.9.0"
  }
}
JSON
if [ -n "$NODE_MODULES" ]; then
  if command -v cygpath >/dev/null 2>&1; then
    # Windows: a junction, because `ln -s` in Git Bash copies the folder
    cmd //c mklink //J "$(cygpath -w "$DEST/node_modules")" "$(cygpath -w "$NODE_MODULES")" >/dev/null
  else
    ln -s "$NODE_MODULES" "$DEST/node_modules"
  fi
fi
echo "created $DEST"
