"""Write the OpenSCAD model version into repository print files."""

import argparse
import re
from pathlib import Path
from tempfile import NamedTemporaryFile
from zipfile import ZipFile


def stamp_stl(path, title):
    with path.open("r+b") as stl:
        header = stl.read(84)
        triangles = int.from_bytes(header[80:], "little")
        if len(header) != 84 or path.stat().st_size != 84 + 50 * triangles:
            raise ValueError(f"{path} is not a binary STL")
        stl.seek(0)
        stl.write(title.ljust(80, b"\0"))


def stamp_3mf(path, title):
    model_part = "3D/3dmodel.model"
    title_pattern = rb'<metadata\b(?=[^>]*\bname="Title")[^>]*?(?:/>|>[^<]*</metadata>)'
    metadata = b'<metadata name="Title" preserve="1">' + title + b"</metadata>"

    with NamedTemporaryFile(dir=path.parent, delete=False) as temporary:
        temporary_path = Path(temporary.name)
    try:
        with ZipFile(path) as source, ZipFile(temporary_path, "w") as output:
            model = source.read(model_part)
            revised, replaced = re.subn(title_pattern, metadata, model, count=1)
            if not replaced:
                revised, inserted = re.subn(
                    rb"(?m)^([ \t]*)<resources>",
                    rb"\1" + metadata + rb"\n\1<resources>",
                    model,
                    count=1,
                )
                if not inserted:
                    raise ValueError(f"{path} has no model resources")
            if revised == model:
                return
            for entry in source.infolist():
                data = revised if entry.filename == model_part else source.read(entry)
                output.writestr(entry, data)
        temporary_path.chmod(path.stat().st_mode & 0o777)
        temporary_path.replace(path)
    finally:
        temporary_path.unlink(missing_ok=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("files", nargs="+", type=Path)
    args = parser.parse_args()

    source = Path(__file__).resolve().parents[1] / "insignia_spool_bumper.scad"
    match = re.search(r'^model_version = "([0-9]+\.[0-9]+\.[0-9]+)";$', source.read_text(), re.M)
    if not match:
        parser.error(f"expected a three-part model_version in {source.name}")
    title = f"Insignia spool bumper v{match[1]}".encode("ascii")
    if len(title) > 80:
        parser.error("model title exceeds the binary STL header size")

    stamp = {".stl": stamp_stl, ".3mf": stamp_3mf}
    for path in args.files:
        if path.suffix not in stamp:
            parser.error(f"expected an STL or 3MF file, got {path}")
        stamp[path.suffix](path, title)


if __name__ == "__main__":
    main()
