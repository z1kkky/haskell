#!/usr/bin/env python3
"""Regression tests for exercise 3; inputs and expected results are below."""

from pathlib import Path
import os
import subprocess
import tempfile


CASES = [
    ("empty", "", ""),
    ("no anchors", '<link href="https://example.org/style">', ""),
    ("two anchors", '<a href="https://example.org/a">A</a><a href="https://example.org/b">B</a>',
     "https://example.org/a\nhttps://example.org/b\n"),
    ("Russian prefix", '<h1>Ссылки</h1><a href="https://example.org/a">А</a>',
     "https://example.org/a\n"),
    ("Russian URL and prefix", 'Текст <a href="https://example.org/путь?я=ё">А</a>',
     "https://example.org/путь?я=ё\n"),
    ("only https anchors", '<link href="https://example.org/style"><a href="http://example.org/">A</a>'
     '<a href="/local">B</a><a href="https://example.org/">C</a>', "https://example.org/\n"),
    ("not data-href", '<a data-href="https://wrong.org/" href="https://example.org/">A</a>',
     "https://example.org/\n"),
    ("not another tag", '<area href="https://wrong.org/"><abbr href="https://wrong.org/">X</abbr>', ""),
    ("attributes", '<a class="ссылка" href="https://example.org/a?x=1&amp;y=2#part" target="_blank">A</a>',
     "https://example.org/a?x=1&amp;y=2#part\n"),
    ("multiline tag and spaces", '<a\n class="ссылка"\n href = "https://example.org/a">A</a>',
     "https://example.org/a\n"),
    ("duplicate URLs", '<a href="https://example.org/">A</a>текст<a href="https://example.org/">B</a>',
     "https://example.org/\nhttps://example.org/\n"),
]


def check(executable: Path, root: Path) -> None:
    working_directory = root / "18.11" / "3"
    working_directory.mkdir(parents=True, exist_ok=True)
    for name, source, expected in CASES:
        (root / "L1.html").write_text(source, encoding="utf-8")
        # A pre-existing result must be overwritten, including for empty input.
        output = working_directory / "https-urls.txt"
        output.write_bytes(b"old result\n")
        environment = dict(os.environ, LC_ALL="C")
        subprocess.run([str(executable)], cwd=working_directory, env=environment,
                       check=True, timeout=10)
        actual = output.read_bytes()
        if actual != expected.encode("utf-8"):
            raise AssertionError(f"{name}: {actual!r} != {expected.encode('utf-8')!r}")
        print(f"OK: task 3 / {name}")


def main() -> None:
    task = Path(__file__).resolve().parent
    with tempfile.TemporaryDirectory(prefix="haskell-task3-") as temporary:
        root = Path(temporary)
        executable = root / "x3"
        subprocess.run(["ghc", "-Wall", "-Werror", "-outputdir", str(root / "build"),
                        str(task / "app" / "Main.hs"), "-package", "regex-pcre-builtin",
                        "-package", "bytestring", "-package", "text",
                        "-o", str(executable)], check=True)
        check(executable, root)
    print("Task 3: all tests passed.")


if __name__ == "__main__":
    main()
