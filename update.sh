#!/usr/bin/env bash
set -e

REPOS=(
  "libLodestone|git@github.com:Team-Lodestone/libLodestone.git|main"
  "Lodestone.CLI|git@github.com:Team-Lodestone/CLI.git|main"
  "Lodestone.App|git@github.com:Team-Lodestone/App.git|main"
  "Documentation|git@github.com:Team-Lodestone/Documentation.git|main"
  "JavaObjectStreams|git@github.com:Team-Lodestone/JavaObjectStreams.git|master"
  "libnbtplusplus|git@github.com:Team-Lodestone/libnbtplusplus.git|main"
  "libBIO|https://git.dexrn.me/Dexrn/libBIO.git|main"
  "libLCE|git@github.com:DexrnZacAttack/libLCE.git|main"
  "TFW|https://git.dexrn.me/Dexrn/TFW.git|main"
)

pull=true
for arg in "$@"; do
    if [[ "$arg" == "--no-pull" ]]; then
        pull=false
        break
    fi
done

for repo in "${REPOS[@]}"; do
  IFS="|" read -r dir url branch <<< "$repo"

  if [ -d "$dir" ]; then
    if [ "$pull" != true ]; then
      continue
    fi

    echo "Pulling $dir..."
    git -C "$dir" pull --ff-only
  else
    echo "Cloning $dir ($branch)..."
    git clone -b "$branch" "$url" "$dir"
  fi
done
