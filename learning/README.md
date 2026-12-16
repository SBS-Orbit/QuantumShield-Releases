# QuantumShield website release catalog

Fetch [index.json](https://raw.githubusercontent.com/SBS-Orbit/QuantumShield-Releases/main/learning/index.json)
once for the release list. It contains published releases ordered by publication
date, newest first. Each item includes a summary and an absolute `detail_url`
for a complete, standalone version document. Use `tag` as the permanent page
key. Page numbers change as new releases arrive.

## Pagination example

```js
const base = "https://raw.githubusercontent.com/SBS-Orbit/QuantumShield-Releases/main/learning/";

async function readJSON(url) {
  const response = await fetch(url);
  if (!response.ok) throw new Error("Release data unavailable");
  const data = await response.json();
  if (data.schema_version !== 1) throw new Error("Unsupported catalog");
  return data;
}

const index = await readJSON(base + "index.json");
function page(number, size = 3) {
  const start = (number - 1) * size;
  return {
    pages: Math.ceil(index.total / size),
    items: index.releases.slice(start, start + size)
  };
}

async function openVersion(tag) {
  const item = index.releases.find(r => r.tag === tag);
  if (!item) throw new Error("Unknown version");
  return readJSON(item.detail_url);
}
```

Call `page(1)` for the first page and `openVersion(item.tag)` when a visitor
chooses a version. No GitHub token is required. Allow for CDN caching and
retry a newly published link if it is briefly unavailable.

## Display rules

- Show `channel` as the release badge. An alpha tag remains experimental
  even when GitHub marks `github_prerelease` false. Newest does not imply stable.
- Times are UTC. File limits and download sizes are bytes. Divide by 2^20
  for MiB or 2^40 for TiB. Use `max_file_bytes` for the plaintext file limit.
- Render `changelog_markdown` and `release_notes_markdown` as sanitized
  Markdown or plain text. Use `documentation` for guides and terms at that tag.
- Filter `assets` by `kind` (installer, archive or binary), `platform` and
  `architecture`. A universal Mac installer supports both Intel and Apple silicon.
  Use the supplied `url` directly. Show `sha256` and optional `signature_url`
  for verification. Checksums, provenance and signature files are separate
  assets. Some older releases lack signatures or setup wizards.

## Maintenance

The local publisher rebuilds this catalog after publication. After editing
or withdrawing a release, run the local catalog refresh. Manual refresh
through GitHub Actions remains available as a fallback. Drafts are excluded. A withdrawn
release disappears from the current index and its version file is removed.
Each refresh commits all changed JSON together. No website deployment is needed.
Edit the public changelog for release highlights. Update the generator when
the product introduces new algorithms, limits or package naming conventions.

## Learning guides

Starting with v0.3.0-beta.1, list entries and detail documents expose
`learning_url` for a version-pinned GitHub guide and `learning_markdown_url`
for its raw Markdown. Show a **Learn this version** link when present.
Older releases omit both fields. Sanitize rendered Markdown and resolve
relative links against the guide URL. Keep each guide under `learning/<tag>.md`
in the tagged commit and on main.
