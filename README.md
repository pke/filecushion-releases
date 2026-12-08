# FileCushion releases

FileCushion is a small, fast disk usage analyzer with a cushion treemap for Windows, macOS and Linux.
Free for personal use.

This repository holds no code, only the release downloads, as a mirror of
<https://filecushion.app/update/>: the same files with the same SHA-256 hashes.
Each release is one platform and version, tagged `windows-vX.Y.Z`, `mac-vX.Y.Z` or `linux-vX.Y.Z`.

## Scoop

This repository is also FileCushion's Scoop bucket (`bucket/filecushion.json`, updated with each
Windows release):

```pwsh
scoop bucket add filecushion https://github.com/pke/filecushion-releases
scoop install filecushion/filecushion
```

Updates come through Scoop (`scoop update filecushion`); an install from Scoop does not update itself.

Downloads, documentation and support: <https://filecushion.app>