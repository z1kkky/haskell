#!/usr/bin/env python3
"""Regression tests for exercise 4; each heading becomes one output line."""

from pathlib import Path
import os
import subprocess
import tempfile


CASES = [
    ("empty", "", ""),
    ("no headings", "<p>Текст</p>", ""),
    ("indent and prefix", "  Текст <h3>Заголовок</h3>", "Заголовок\n"),
    ("adjacent headings", "<h1>Первый</h1><H2>Второй</H2>", "Первый\nВторой\n"),
    ("multiline heading", "<h3>  Много\n  строчный\r\n заголовок\t </h3>",
     "Много строчный заголовок\n"),
    ("all levels and cases",
     "".join(f"<h{n}>Нижний {n}</h{n}><H{n}>Верхний {n}</H{n}>" for n in range(1, 7)),
     "".join(f"Нижний {n}\nВерхний {n}\n" for n in range(1, 7))),
    ("attributes", '<H2 class="заголовок">Ёлка и ёж</h2>', "Ёлка и ёж\n"),
    ("empty heading", "<h1></h1><h2>  \n </h2>", "\n\n"),
    ("not headings", "<h0>Ноль</h0><h7>Семь</h7><h10>Десять</h10>", ""),
    ("mismatched levels", "<h2>Не закрыт</h3>", ""),
]


def check(executable: Path, root: Path) -> None:
    working_directory = root / "18.11" / "4"
    working_directory.mkdir(parents=True, exist_ok=True)
    for name, source, expected in CASES:
        (root / "L1.html").write_text(source, encoding="utf-8")
        output = working_directory / "headings.txt"
        output.write_bytes(b"old result\n")
        subprocess.run([str(executable)], cwd=working_directory,
                       env=dict(os.environ, LC_ALL="C"), check=True, timeout=10)
        actual = output.read_bytes()
        if actual != expected.encode("utf-8"):
            raise AssertionError(f"{name}: {actual!r} != {expected.encode('utf-8')!r}")
        print(f"OK: task 4 / {name}")


def main() -> None:
    task = Path(__file__).resolve().parent
    with tempfile.TemporaryDirectory(prefix="haskell-task4-") as temporary:
        root = Path(temporary)
        executable = root / "x4"
        subprocess.run(["ghc", "-Wall", "-Werror", "-outputdir", str(root / "build"),
                        str(task / "app" / "Main.hs"), "-package", "regex-pcre-builtin",
                        "-package", "bytestring", "-package", "text",
                        "-o", str(executable)], check=True)
        check(executable, root)
    print("Task 4: all tests passed.")


if __name__ == "__main__":
    main()
