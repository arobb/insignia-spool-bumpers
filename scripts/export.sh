#!/bin/sh
# Export the default ring and fit-test segment.
set -eu
cd "$(dirname "$0")/.."
mkdir -p print
for format in stl 3mf; do
    if [ "$format" = stl ]; then
        export_format=binstl
    else
        export_format=3mf
    fi
    openscad --hardwarnings --export-format "$export_format" -o "print/spool-bumper.$format" insignia_spool_bumper.scad
    openscad --hardwarnings --export-format "$export_format" -D 'full_ring=false' -o "print/test-segment.$format" insignia_spool_bumper.scad
done
