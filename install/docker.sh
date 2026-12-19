#!/bin/bash

if [[ $# != 4 ]]; then
    echo "Error: Missing build target. Options are all, debian, rpm, arch"
    exit 1

# Determine project directories
script_dir="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)"
project_root="$(CDPATH= cd -- "$script_dir/.." && pwd)"
output_dir="$project_root/output"
bin_dir="$output_dir/bin"
logs_dir="$output_dir/logs"

# Clean old builds so executables don't get copied into the containers
make clean

