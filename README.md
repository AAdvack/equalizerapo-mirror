# Equalizer APO — Unofficial Git Mirror

This repository is an unofficial mirror of the Equalizer APO source code.

- Original project (SourceForge): https://sourceforge.net/projects/equalizerapo/
- Official source (SVN): https://svn.code.sf.net/p/equalizerapo/code/
- SourceForge Git mirror used for import: https://git.code.sf.net/p/equalizerapo/code

This mirror is provided for convenience and version control. It is not maintained by the original author of Equalizer APO. No authorship or ownership of the original work is claimed here. All original code, files, and license headers remain intact.

## License

Equalizer APO is licensed under the GNU General Public License v2.0. See `License.txt` for the full text. This mirror does not change or remove any license headers.

## What is mirrored

- Source code and project files from the official repository.
- No installers, DLLs, or other build artifacts are versioned in this repository. Use GitHub Releases if you need archived binaries.

## Updating

Pull new changes from the SourceForge Git mirror and push to your GitHub destination:

```bash
git fetch origin
git merge origin/main --ff-only
git push github main --tags
```
" instructions">
Mirror README for the cloned source repo.