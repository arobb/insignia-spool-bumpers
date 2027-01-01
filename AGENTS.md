# Agent instructions

Follow the [agent-protocol writing profile](https://github.com/arobb/agent-protocol/blob/main/WRITING.md) for documentation, comments and commit messages. This repository does not use the agent coordination protocol.

Read README.md before changing the model. Keep all units in millimeters and preserve the ability to generate a full ring or a test segment. Render both modes with OpenSCAD after changing geometry. Update the documented dimensions and distinguish measurements, assumptions, print observations and CAD verification. Do not claim physical fit or printer compatibility without evidence.

Keep the four ready-to-import exports in print/ synchronized with the OpenSCAD source. Run scripts/export.sh after geometry changes and check both formats and both modes. Keep other generated files and printer-specific G-code out of git.

Keep the two `*-creality-k2.3mf` projects in print/ synchronized with the geometry exports. Save them unsliced in Creality Print. Check for private paths, printer identifiers, credentials and embedded toolpaths before adding the projects to git. Reopen and slice both final files after any cleanup, then record the settings and verification in README.md.

When the geometry or its defaults change, update `model_version` in the SCAD source and the documented version in README.md. The export script writes the version into the geometry exports. Stamp the corresponding native projects after saving them in Creality Print.
