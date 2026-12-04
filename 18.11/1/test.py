#!/usr/bin/env python3
"""Autotests for exercise 1: count every literal '<' in a UTF-8 file."""

from pathlib import Path
import os
import subprocess
import tempfile


CASES = [
    ("empty", "", 0),
    ("no less-than signs", "Обычный текст > &lt;\n", 0),
    ("one sign", "<", 1),
    ("adjacent signs", "<<<<", 4),
    ("HTML tags", '<html><body><p class="x">Текст</p></body></html>', 6),
    ("not only tags", "1 < 2; 3 < 4\n<!-- comment -->", 3),
    ("Russian and Unicode", "Ёж < ёлки\n中文 < 😀\n", 2),
    ("several lines", "<h1>Заголовок</h1>\n\n<p>Текст</p>\n", 4),
    ("CRLF", "<a>\r\nТекст\r\n</a>\r\n", 2),
    ("no final newline", "текст\n<конец", 1),
]


def check(executable: Path, root: Path) -> None:
    working_directory = root / "18.11" / "1"
    working_directory.mkdir(parents=True)
    source_file = root / "L1.html"
    for name, source, expected in CASES:
        source_bytes = source.encode("utf-8")
        source_file.write_bytes(source_bytes)
        result = subprocess.run(
            [str(executable)], cwd=working_directory,
            env=dict(os.environ, LC_ALL="C"), check=True,
            capture_output=True, timeout=10,
        )
        expected_bytes = f"{expected}\n".encode("ascii")
        if result.stdout != expected_bytes:
            raise AssertionError(f"{name}: {result.stdout!r} != {expected_bytes!r}")
        if result.stderr:
            raise AssertionError(f"{name}: unexpected stderr: {result.stderr!r}")
        if source_file.read_bytes() != source_bytes:
            raise AssertionError(f"{name}: input file was changed")
        print(f"OK: task 1 / {name}")


def main() -> None:
    task = Path(__file__).resolve().parent
    with tempfile.TemporaryDirectory(prefix="haskell-task1-") as temporary:
        root = Path(temporary)
        executable = root / "x1"
        subprocess.run(
            ["ghc", "-Wall", "-Werror", "-outputdir", str(root / "build"),
             str(task / "app" / "Main.hs"), "-o", str(executable)],
            check=True,
        )
        check(executable, root)
    print("Task 1: all tests passed.")


if __name__ == "__main__":
    main()
