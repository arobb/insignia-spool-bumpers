# Agent instructions

Follow the [agent-protocol writing profile](https://github.com/arobb/agent-protocol/blob/main/WRITING.md) for documentation, comments and commit messages. This repository does not use the agent coordination protocol.

Read README.md before changing the model. Keep all units in millimeters and preserve the ability to generate a full ring or a test segment. Render both modes with OpenSCAD after changing geometry. Update the documented dimensions and distinguish measurements, assumptions, print observations and CAD verification. Do not claim physical fit or printer compatibility without evidence.

Keep the four ready-to-import exports in print/ synchronized with the OpenSCAD source. Run scripts/export.sh after geometry changes and check both formats and both modes. Keep other generated files and printer-specific G-code out of git.
