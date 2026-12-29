#!/bin/bash
# Starts the local Shopify theme preview for RELU ARCHIVE (macOS).
# Double-click this file in Finder to run it.
cd "$(dirname "$0")" || exit 1

echo "Getting the latest version..."
git pull || echo "git pull failed. Continuing with the files on this Mac."

if [ -f .store-password ]; then
  password="$(cat .store-password)"
else
  read -r -s -p "Store password: " password
  echo
  read -r -p "Save it on this Mac so you are not asked again? (y/n): " save
  if [ "$save" = "y" ]; then
    printf '%s' "$password" > .store-password
    chmod 600 .store-password
  fi
fi

shopify theme dev --store xhnadb-ug.myshopify.com --store-password "$password"
