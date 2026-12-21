"""Check the Beijing date version against the commit and build the release ZIP."""

from datetime import datetime
from pathlib import Path
import re
import subprocess
import sys
from zipfile import ZIP_DEFLATED, ZipFile
from zoneinfo import ZoneInfo


def git(*args):
    return subprocess.check_output(["git", *args])


def committed(path):
    return git("show", f"HEAD:{path}")


date = datetime.fromtimestamp(int(git("show", "-s", "--format=%ct")), ZoneInfo("Asia/Shanghai"))
version = date.strftime("%Y.%m.%d")
tag = "v" + version
for name in ("hitmlgrep.dtx", "hitmlgrep.cls"):
    text = committed(name).decode()
    declarations = re.findall(r"^\\ProvidesExplClass\{hitmlgrep\}\{([^}]+)\}\{([^}]+)\}", text, re.M)
    if declarations != [(date.strftime("%Y-%m-%d"), version)]:
        sys.exit(f"{name}: expected {tag} and {date:%Y-%m-%d} in the class declaration")
if re.findall(rb"\\medskip (v[0-9.]+)\\quad", committed("hitmlgrep.dtx")) != [tag.encode()]:
    sys.exit(f"hitmlgrep.dtx: expected {tag} on the manual title page")

if "--zip" in sys.argv:
    files = (
        ".gitignore", ".vscode/settings.json", "README.md", "docxlike.lua", "docxlike.sty",
        "figures/experiment-dense.pdf", "figures/experiment-linear.pdf", "figures/experiment-overfit.pdf",
        "figures/experiment-regularized.pdf", "figures/experiment-samples.pdf", "figures/preview.png",
        "hitmlgrep.bst", "hitmlgrep.cls", "hitmlgrep.csl", "hitmlgrep.pdf",
        "latexmkrc", "main.pdf", "main.tex", "references.bib",
    )
    with ZipFile(Path("hitmlgrep.zip"), "w", ZIP_DEFLATED) as archive:
        for name in files:
            archive.writestr(name, committed(name))
print(tag)
