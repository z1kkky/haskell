#!/usr/bin/env python3
"""Autotests for exercise 2: write input lines 3, 6, 9, ... in UTF-8."""

from pathlib import Path
import os
import subprocess
import tempfile


CASES = [
    ("empty", "", ""),
    ("one line", "one\n", ""),
    ("two lines", "one\ntwo\n", ""),
    ("three lines", "one\ntwo\nthree\n", "three\n"),
    ("four lines", "one\ntwo\nthree\nfour\n", "three\n"),
    ("five lines", "one\ntwo\nthree\nfour\nfive\n", "three\n"),
    ("six lines", "1\n2\n3\n4\n5\n6\n", "3\n6\n"),
    ("nine lines", "1\n2\n3\n4\n5\n6\n7\n8\n9\n", "3\n6\n9\n"),
    ("incomplete final group", "1\n2\n3\n4\n5\n6\n7\n8\n", "3\n6\n"),
    ("no final newline", "1\n2\n3\n4\n5\n6", "3\n6\n"),
    ("empty selected line", "first\nsecond\n\nfourth\nfifth\nlast\n", "\nlast\n"),
    ("only empty lines", "\n\n\n\n\n\n", "\n\n"),
    ("keep whitespace", "1\n2\n  three\t \n4\n5\n\t six  \n", "  three\t \n\t six  \n"),
    ("UTF-8", "Раз\nДва\nЁлка и ёж\n四\n五\n中文 😀\n", "Ёлка и ёж\n中文 😀\n"),
    ("repeated lines", "same\nsame\nsame\nsame\nsame\nsame\n", "same\nsame\n"),
]


def check(executable: Path, root: Path) -> None:
    working_directory = root / "18.11" / "2"
    working_directory.mkdir(parents=True)
    source_file = root / "L1.html"
    output = working_directory / "every-third-line.txt"
    for name, source, expected in CASES:
        source_bytes = source.encode("utf-8")
        source_file.write_bytes(source_bytes)
        # A previous result must not remain, even when no lines are selected.
        output.write_bytes(b"old result\n" * 20)
        result = subprocess.run(
            [str(executable)], cwd=working_directory,
            env=dict(os.environ, LC_ALL="C"), check=True,
            capture_output=True, timeout=10,
        )
        actual = output.read_bytes()
        expected_bytes = expected.encode("utf-8")
        if actual != expected_bytes:
            raise AssertionError(f"{name}: {actual!r} != {expected_bytes!r}")
        if result.stdout or result.stderr:
            raise AssertionError(f"{name}: unexpected console output: {result!r}")
        if source_file.read_bytes() != source_bytes:
            raise AssertionError(f"{name}: input file was changed")
        print(f"OK: task 2 / {name}")


def main() -> None:
    task = Path(__file__).resolve().parent
    with tempfile.TemporaryDirectory(prefix="haskell-task2-") as temporary:
        root = Path(temporary)
        executable = root / "x2"
        subprocess.run(
            ["ghc", "-Wall", "-Werror", "-outputdir", str(root / "build"),
             str(task / "app" / "Main.hs"), "-o", str(executable)],
            check=True,
        )
        check(executable, root)
    print("Task 2: all tests passed.")


if __name__ == "__main__":
    main()
