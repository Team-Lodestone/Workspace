#!/usr/bin/env bash
set -e

REPOS=(
  "libLodestone|github.com:Team-Lodestone/libLodestone.git|main"
  "Lodestone.CLI|github.com:Team-Lodestone/CLI.git|main"
  "Lodestone.App|github.com:Team-Lodestone/App.git|main"
  "JavaObjectStreams|github.com:Team-Lodestone/JavaObjectStreams.git|main"
  "libnbtplusplus|github.com:Team-Lodestone/libnbtplusplus.git|main"
  "libBIO|git.dexrn.me:Dexrn/libBIO.git|main"
  "libLCE|github.com:DexrnZacAttack/libLCE.git|main"
  "TFW|git.dexrn.me:Dexrn/TFW.git|main"
)

for repo in "${REPOS[@]}"; do
  IFS="|" read -r dir url branch <<< "$repo"

  if [ -d "$dir" ]; then
    echo "Pulling $dir..."
    git -C "$dir" pull --ff-only
  else
    echo "Cloning $dir ($branch)..."
    git clone -b "$branch" "$url" "$dir"
  fi
done
