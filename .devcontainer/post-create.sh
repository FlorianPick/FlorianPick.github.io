#!/usr/bin/env bash
set -e
# Theme (Blowfish) liegt als Git-Submodul in themes/blowfish
git submodule update --init --recursive
hugo version
