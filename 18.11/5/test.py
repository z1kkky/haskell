#!/usr/bin/env python3
"""Regression tests for exercise 5; UTF-8 headings are converted to CP866."""

from pathlib import Path
import os
import subprocess
import tempfile


CASES = [
    ("empty", "", ""),
    ("ASCII", "Plain ASCII text\nwith two lines\n", "Plain ASCII text\nwith two lines\n"),
    ("Russian and Ёё", "Ёлка, ёж, съешь ещё этих мягких французских булок\n",
     "Ёлка, ёж, съешь ещё этих мягких французских булок\n"),
    ("all Russian letters", "АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ\n"
     "абвгдеёжзийклмнопрстуфхцчшщъыьэюя\n",
     "АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ\n"
     "абвгдеёжзийклмнопрстуфхцчшщъыьэюя\n"),
    ("no trailing newline", "Заголовок без перевода строки", "Заголовок без перевода строки"),
]


def check(executable: Path, root: Path) -> None:
    working_directory = root / "18.11" / "5"
    working_directory.mkdir(parents=True, exist_ok=True)
    source = root / "18.11" / "4" / "headings.txt"
    source.parent.mkdir(parents=True, exist_ok=True)
    output = working_directory / "headings-cp866.txt"

    for name, contents, expected in CASES:
        original = contents.encode("utf-8")
        source.write_bytes(original)
        output.write_bytes(b"old result\n")
        subprocess.run([str(executable)], cwd=working_directory,
                       env=dict(os.environ, LC_ALL="C"), check=True, timeout=10)

        actual = output.read_bytes()
        expected_bytes = expected.encode("cp866")
        if actual != expected_bytes:
            raise AssertionError(f"{name}: {actual!r} != {expected_bytes!r}")
        if source.read_bytes() != original:
            raise AssertionError(f"{name}: source file was modified")
        print(f"OK: task 5 / {name}")


def main() -> None:
    task = Path(__file__).resolve().parent
    with tempfile.TemporaryDirectory(prefix="haskell-task5-") as temporary:
        root = Path(temporary)
        executable = root / "x5"
        subprocess.run(["ghc", "-Wall", "-Werror", "-outputdir", str(root / "build"),
                        str(task / "app" / "Main.hs"), "-o", str(executable)], check=True)
        check(executable, root)
    print("Task 5: all tests passed.")


if __name__ == "__main__":
    main()
