# Upstream synchronization

## Current baseline

| Item | Value |
| --- | --- |
| Upstream | https://github.com/Coow/GT-Plus |
| Integrated branch | `upstream/main` |
| Integrated commit | `fafa46002887c3701efcf43c0a3fdac9167f1c7d` |
| Upstream version file | `0.1.33` |
| Latest upstream release tag at integration | `0.1.27` |
| Skipped upstream changes | None through the integrated commit |

The upstream version file and release tags can differ. The fork has its own
version in `fork-version.json`. Keep the upstream `version.json` intact when
integrating changes.

## Updating

Start with a clean working tree. Fetch both remotes and update the local
`main` from `origin/main` using `git pull --ff-only origin main`. Inspect
the new tag or commit and compare it with the baseline above.

1. Create a branch named `sync/upstream-<tag-or-short-sha>` from `main`.
2. Review `git log` and `git diff` between the recorded baseline and the
   target. Merge the target with `git merge --no-ff <target>` when the
   changes fit. For substantial divergence, cherry-pick the needed commits
   and record omissions below.
3. Resolve conflicts with the macOS shortcuts, trackpad handling, app bundle
   and fork version in mind. Preserve the upstream license and attribution.
4. Run the GTZIP smoke check and build both platforms. Review the manual UI
   checklist in the pull request template, including pinch zoom on macOS.
5. Update this file with the target SHA, version and any skipped commits.
   Push the branch to `origin` and open a PR against `main` for review.
   Merge only after review.

For a selected integration, record each omitted commit and the reason here.
Do not use GitHub's automatic Sync fork to update `main` directly.

## Local validation for GT-Plus

Run `dotnet run --project tools/GtZipSmoke -- gtzip-examples` from the repository
root. Build macOS with `./macos/build-app.sh osx-arm64` and Windows with
`dotnet publish src/GtPlus/GtPlus.csproj -c Release -r win-x64 --self-contained true`.
Open and save a representative GTZIP in the editor. Check shortcuts, canvas
navigation and pinch zoom on macOS, and keyboard and canvas interaction on
Windows. Record any checks that could not be performed in the PR.
