# Insignia cardboard spool bumpers for Creality CFS

This parametric OpenSCAD model covers the cardboard edges of a nominal 200 mm Insignia PLA filament spool with plastic rolling surfaces. The rings reduce contact between the cardboard and the rollers in the Creality CFS (Creality Filament System). Print one ring for each spool flange.

Two PLA rings printed on a Creality K2 work on an Insignia spool in the CFS. The rings have some defects on the retaining lip, but the defects have not prevented use. Long-term CFS use and fit across different spools have not been confirmed.

## Dimensions

The spool measurements are approximate ruler measurements. Measure your own spool before printing.

| Dimension | Value |
|---|---:|
| Spool diameter | 7 7/8 in (200.025 mm) |
| Spool width | 2 5/8 in (66.675 mm) |
| Assumed cardboard thickness | 3.0 mm |
| Ring inside diameter at tread | 200.125 mm |
| Ring outside diameter | 201.525 mm |
| Slot width | 3.1 mm |
| Ring axial width | 3.9 mm |
| Tread thickness | 0.7 mm |
| Lip thickness | 0.4 mm |
| Bottom lip depth | 2.5 mm |
| Top lip depth | 1.5 mm |

The two rings add about 0.8 to 1.0 mm to the spool width, depending on how the cardboard seats in the slots. Check the finished spool against the [CFS filament compatibility specifications](https://wiki.creality.com/en/cfs/cfs-filament-compatibility). Do not force a tight spool into the CFS.

## Print in Creality Print

Download the test segment first to check how the cardboard seats in the slot. Print one full ring per flange after the test fits.

| Model | Creality K2 project | Geometry-only downloads |
|---|---|---|
| Test segment | [Creality Print 3MF](print/test-segment-creality-k2.3mf?raw=true) | [STL](print/test-segment.stl?raw=true) · [3MF](print/test-segment.3mf?raw=true) |
| Full ring | [Creality Print 3MF](print/spool-bumper-creality-k2.3mf?raw=true) | [STL](print/spool-bumper.stl?raw=true) · [3MF](print/spool-bumper.3mf?raw=true) |

In Creality Print, use **File → Open Project** for the K2 projects. Each contains one centered model at 100% scale, with the longer lip on the build plate. Confirm the printer, nozzle, build plate and filament match your setup, then slice and check the preview.

For a different printer or slicer, import the geometry-only STL or 3MF as a model. Both use millimeters and have the longer lip down. Keep the model at 100% scale and center one ring per plate. Select your printer, nozzle and PLA profile before applying the [slicer settings](#slicer-settings). If the slicer cannot open a 3MF, use the STL. All downloads work without OpenSCAD.

## Customize the model in OpenSCAD

1. Open [insignia_spool_bumper.scad](insignia_spool_bumper.scad) in [OpenSCAD](https://openscad.org/).
2. Set `full_ring = false` in the Customizer to generate a 12-degree test segment. Render (F6) and export as STL.
3. Print the segment and check that the cardboard seats in the slot. Adjust `cardboard_thickness`, `slot_clearance` or `radial_clearance` as needed.
4. Set `full_ring = true`, render and export again. Print two rings flat, with the longer lip on the build plate.

For command-line use:

```sh
openscad -D 'full_ring=false' -o test-segment.stl insignia_spool_bumper.scad
openscad -o spool-bumper.stl insignia_spool_bumper.scad
```

The full ring needs a build plate large enough for its outside diameter and any brim. Run `sh scripts/export.sh` with OpenSCAD and Python 3.8 or later to regenerate all four geometry exports.

## Model version

Version 1.0.0 identifies the geometry and defaults documented here. OpenSCAD reports `model_version` in the console. The repository exports carry the same version in the binary STL header or the 3MF document title.

When updating the geometry or its defaults, change `model_version` in the SCAD source and regenerate the geometry exports. After saving the matching K2 projects in Creality Print, run:

```sh
python3 scripts/stamp-model-version.py print/*-creality-k2.3mf
```

## Slicer settings

The successful reprint used the following settings, recovered from the saved Creality K2 G-code. Start with your printer's PLA profile and change only the settings needed for the thin walls.

| Setting | Value |
|---|---|
| Nozzle diameter | 0.4 mm |
| Layer height | 0.2 mm |
| Wall generator | Arachne |
| Wall loops | 3 |
| Unsupported wall last | Enabled |
| Brim | Outer only, 5 mm, 0.1 mm gap |
| Supports | Disabled |
| Nozzle / bed temperature | 220°C / 50°C |
| Part cooling fan for overhangs | 100% |

Check the sliced preview for a continuous tread and both retaining lips. Let the build plate cool to room temperature before removing the ring. Remove any brim, check for sharp edges or loose material, and make sure the ring stays attached and rolls freely. Check that the lid closes and the filament feeds and retracts without binding.

### K2 project settings

The projects use the Creality K2 0.4 mm nozzle, Generic PLA, Textured PEI Plate and a process based on the 0.20 mm Standard preset. They apply the settings above where available. Creality Print 8.0.0.7738 uses its Inner/Outer wall sequence for these projects. That version does not expose an Unsupported wall last setting.

The upper lip extends over an unsupported gap. The projects cap overhang wall speeds at 25 mm/s and retain the preset's 10 mm/s setting for the 75% overhang range. The slower upper-lip settings have only been checked in the slicer.

If the lip prints poorly, try a 0.16 mm layer height on the test segment and keep Arachne. Check the speed and extrusion paths in the sliced preview and test one change at a time. Keep the square-corner profile. An earlier prototype used 0.15 mm internal chamfers, but the outer chamfer did not print and the inner chamfer produced a single filament line at 0.2 mm layer height. Both chamfers were removed.

## Verification and provenance

OpenSCAD 2021.01 exported both modes as closed STL and 3MF meshes with matching dimensions. The original saved SCAD used a 0.8 mm top lip and defaulted to the test segment. The 1.5 mm top lip was retained when the prototype chamfers were removed. The successful print's outer and inner top perimeter positions corroborate that depth. This repository uses it and defaults to the full ring. The successful print's saved G-code contains 20 layers at 0.2 mm. The exact SCAD parameter set used for that print was not saved with the G-code.

Both native projects reopened and sliced in Creality Print 8.0.0.7738 with the embedded profiles. Each produced 19 layers at 0.20 mm with continuous tread and retaining-lip paths and an outer brim within the build area. The upper-lip overhang paths ran at 25 mm/s on the ring and 20 mm/s on the segment. The archives were checked for private metadata and saved without embedded toolpaths. These checks used the slicer only.

## License

The original project files are available under the [Apache License 2.0](LICENSE).

The [OpenSCAD bumper design](insignia_spool_bumper.scad) and its geometry in the STL and 3MF files are also available under the [CERN Open Hardware Licence Version 2 – Permissive](LICENSE-CERN-OHL-P-2.0). Under that license, you may make and distribute physical bumpers. Give recipients access to the notices that apply to the parts you distribute.

Creality-supplied presets embedded in the native 3MF projects are third-party material and retain any applicable terms.
