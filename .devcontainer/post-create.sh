#!/usr/bin/env bash
set -e
# Theme (TailBliss) liegt als Git-Submodul in themes/tailbliss
git submodule update --init --recursive
# Node-Pakete für den CSS-Build (Vite, Tailwind CSS)
npm ci
hugo version
node --version
