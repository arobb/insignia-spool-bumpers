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

Download the test segment first and use the full ring when the test fits.

| Model | Download | Purpose |
|---|---|---|
| Test segment | [STL](print/test-segment.stl?raw=true) · [3MF](print/test-segment.3mf?raw=true) | Check the cardboard fit before printing a ring. |
| Full ring | [STL](print/spool-bumper.stl?raw=true) · [3MF](print/spool-bumper.3mf?raw=true) | Print one per spool flange, two per spool. |

1. Select your printer, nozzle and PLA profile in Creality Print.
2. Import the STL, or open the 3MF as a model. Both formats contain the same geometry and are oriented with the longer lip on the build plate. The STL uses millimeters; the 3MF declares millimeter units.
3. Keep the model at 100% scale. Center one full ring on the build plate per print. The K2 build plate cannot fit two full rings side by side.
4. Apply the settings in [Slicer settings](#slicer-settings), slice and check the preview before printing.

The 3MF files contain geometry only, not Creality Print process, printer or filament presets. If Creality Print does not open a 3MF, import the STL instead. No OpenSCAD installation is needed to use these exports.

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

The full ring needs a build plate large enough for its outside diameter and any brim. Run `sh scripts/export.sh` to regenerate all four repository exports using OpenSCAD.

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

Check the sliced preview for a continuous tread and both retaining lips. Let the build plate cool to room temperature before removing the ring. Remove any brim, check for sharp edges or loose material, and make sure the ring stays attached and rolls freely. Check that the lid closes and the filament feeds and retracts without binding.

### Suggested improvements (untested)

The upper retaining lip extends inward over an unsupported gap. Slower printing may improve its quality.

- Reduce overhang wall speed to no more than 20–25 mm/s for the upper lip. Keep any slower existing settings.
- Keep the part cooling fan at 100% for overhangs, as in the original print.
- If the lip still prints poorly, try a 0.16 mm layer height.
- Keep the Arachne wall generator.

Check the speed and extrusion paths in the sliced preview. Test one change at a time on the short segment before printing a full ring. Keep the square-corner profile. An earlier prototype used 0.15 mm internal chamfers, but the outer chamfer did not print and the inner chamfer produced a single filament line at 0.2 mm layer height. Both chamfers were removed.

The original two rings work, so these suggestions have not been tested and the model geometry remains unchanged.

## Verification and provenance

OpenSCAD 2021.01 exported both modes as closed STL and 3MF meshes. The published exports were checked for closed edges and matching dimensions; they have not been opened in Creality Print in this environment. The saved G-code contains 20 layers at 0.2 mm. The original saved SCAD used a 0.8 mm top lip and defaulted to the test segment. During prototype testing, the 1.5 mm top lip was retained when the chamfers were removed. The successful print's outer and inner top perimeter positions corroborate that depth; this repository uses it and defaults to the full ring. The exact SCAD parameter set used for the successful print was not saved with the G-code.

The repository does not include printer-specific G-code. Generate your own from the exported models using your printer and filament profiles.

## License

[Apache License 2.0](LICENSE).
