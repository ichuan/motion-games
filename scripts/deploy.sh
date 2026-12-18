#!/bin/bash
set -e

echo "Building balloon-popper..."
pnpm build:balloon

echo "Building roaring-motorbike..."
pnpm build:motorbike

echo "Building physics-sandbox..."
pnpm build:sandbox

echo "Building stick-hero..."
pnpm build:stick

echo "Building magic-hand..."
pnpm build:magic

echo "Building water-jutsu..."
pnpm build:water

echo "Building gesture-painter..."
pnpm build:painter

echo "Deploying to games.981234.xyz..."
target=ind:/srv/www/games
# Hub (static HTML + PWA assets) → root
rsync -avz --chmod=D755,F644 apps/hub/index.html apps/hub/manifest.json apps/hub/icon.svg "$target/"

# Keep --delete scoped to each game so the shared /models/ directory survives.
for game in balloon-popper roaring-motorbike physics-sandbox stick-hero magic-hand water-jutsu gesture-painter; do
  rsync -avz --chmod=D755,F644 --delete "apps/game-$game/dist/" "$target/$game/"
done

echo "Done! https://games.981234.xyz"
