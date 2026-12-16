"""Build the website catalog from published GitHub releases and the public changelog."""
import json
import re
import urllib.request
from pathlib import Path

REPO = "SBS-Orbit/QuantumShield-Releases"
WEB = f"https://github.com/{REPO}"
RAW = f"https://raw.githubusercontent.com/{REPO}/main/releases/"
OUT = Path("releases")
VERSION = re.compile(r"v(\d+)\.(\d+)\.(\d+)(?:-([A-Za-z0-9-]+)(?:\.[A-Za-z0-9-]+)*)?(?:\+[A-Za-z0-9.-]+)?")
PLATFORMS = {
    "macOS": ("macOS", "universal"),
    "macOS-AppleSilicon": ("macOS", "arm64"),
    "macOS-Intel": ("macOS", "amd64"),
    "Windows-x64": ("Windows", "amd64"),
    "Linux-x64": ("Linux", "amd64"),
    "Linux-ARM64": ("Linux", "arm64"),
    "darwin-arm64": ("macOS", "arm64"),
    "darwin-amd64": ("macOS", "amd64"),
    "linux-arm64": ("Linux", "arm64"),
    "linux-amd64": ("Linux", "amd64"),
    "windows-amd64": ("Windows", "amd64"),
}


def published():
    # Anonymous requests keep draft metadata out of the website.
    for page in range(1, 10001):
        url = f"https://api.github.com/repos/{REPO}/releases?per_page=100&page={page}"
        with urllib.request.urlopen(url, timeout=45) as response:
            batch = json.load(response)
        yield from batch
        if len(batch) < 100:
            return
    raise ValueError("Too many pages")


def asset(a, urls):
    name = a["name"]
    digest = a.get("digest") or ""
    if not re.fullmatch(r"sha256:[0-9a-f]{64}", digest):
        raise ValueError(f"Missing SHA-256 for {name}")
    kind, target, fmt = "other", "", None
    if name.endswith(".sig"):
        kind = "signature"
    elif name == "SHA256SUMS":
        kind = "checksums"
    elif name == "provenance.json":
        kind = "provenance"
    elif name.startswith("qtmshd-"):
        kind, target = "binary", name[7:].removesuffix(".exe")
        fmt = "exe" if name.endswith(".exe") else "executable"
    elif name.startswith("QuantumShield-"):
        target, _, fmt = name[14:].partition(".")
        kind = "installer" if fmt in ("msi", "pkg") else "archive"
    system, cpu = PLATFORMS.get(target, (None, None))
    return dict(id=a["id"], name=name, label=a.get("label"), kind=kind,
                platform=system, architecture=cpu, format=fmt, bytes=a["size"],
                content_type=a["content_type"], sha256=digest[7:],
                url=urls[name], signature_url=urls.get(name + ".sig"),
                updated_at=a["updated_at"])


def document(r, sections):
    tag = r["tag_name"]
    match = VERSION.fullmatch(tag)
    if not match:
        raise ValueError(f"Unsupported release tag {tag}")
    version = tuple(map(int, match.groups()[:3]))
    channel = match[4] or ("preview" if r["prerelease"] else "stable")
    changes = sections.get(tag, "").strip()
    assets = sorted(r["assets"], key=lambda a: a["name"])
    urls = {a["name"]: a["browser_download_url"] for a in assets}
    if any(a["state"] != "uploaded" for a in assets):
        raise ValueError(f"Incomplete upload for {tag}")
    docs = ["README.md", "CHANGELOG.md", "LICENSE", "GO-LICENSE", "SECURITY.md"]
    if version >= (0, 2, 0) and "QuantumShield-Windows-x64.zip" in urls:
        docs.extend(["QUICK_START.md", "Formula/qtmshd.rb"])
    if version >= (0, 3, 0):
        docs.append("THIRD-PARTY-NOTICES")
    guide = f"learning/{tag}.md"
    guide_url = None
    if Path(guide).is_file():
        docs.append(guide)
        guide_url = f"{WEB}/blob/{tag}/{guide}"
    streaming = version >= (0, 3, 0)
    card = dict(tag=tag, version=tag[1:], title=r["name"] or tag,
                channel=channel, github_prerelease=r["prerelease"],
                published_at=r["published_at"], updated_at=r["updated_at"],
                release_url=r["html_url"], detail_url=RAW + tag + ".json",
                asset_count=len(assets), max_file_bytes=1 << (40 if streaming else 26),
                summary=" ".join(re.split(r"\n(?:-|\n)", changes)[0].lstrip("- ").split())
                or r["name"] or tag)
    if guide_url:
        card["learning_url"] = guide_url
        card["learning_markdown_url"] = f"https://raw.githubusercontent.com/{REPO}/{tag}/{guide}"
    detail = dict(schema_version=1, product="QuantumShield CLI", **card,
                  release_id=r["id"], release_notes_markdown=r["body"] or "",
                  changelog_markdown=changes, streaming=streaming,
                  file_formats=["v1", "v2"] if streaming else ["v1"],
                  algorithms=["ML-KEM-768", "HKDF-SHA256", "AES-256-GCM"],
                  support_email="admin@sbsorbit.com", website="https://sbsorbit.com",
                  documentation={d: f"{WEB}/blob/{tag}/{d}" for d in docs},
                  assets=[asset(a, urls) for a in assets])
    return card, detail


def build(rows):
    parts = re.split(r"^## (v\S+)\s*$", Path("CHANGELOG.md").read_text(), flags=re.M)
    sections = dict(zip(parts[1::2], parts[2::2]))
    cards, files = [], {}
    for r in rows:
        if r["draft"] or not r["published_at"]:
            continue
        card, detail = document(r, sections)
        filename = card["tag"] + ".json"
        if filename in files:
            raise ValueError("Duplicate version")
        files[filename] = detail
        cards.append(card)
    cards.sort(key=lambda c: (c["published_at"], c["tag"]), reverse=True)
    files["index.json"] = dict(schema_version=1, product="QuantumShield CLI",
                               total=len(cards), releases=cards)
    return files


if __name__ == "__main__":
    catalog = build(published())
    OUT.mkdir(exist_ok=True)
    for name, value in catalog.items():
        (OUT / name).write_text(json.dumps(value, indent=2, ensure_ascii=False) + "\n")
    for old in OUT.glob("v*.json"):
        if VERSION.fullmatch(old.stem) and old.name not in catalog:
            old.unlink()
