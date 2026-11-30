---
name: release
description: >-
  Use this skill when the user asks to make, prepare, or cut a new release, or bump the app version and changelog.
  Bumps MARKETING_VERSION in the Xcode project, generates a CHANGELOG.md entry by comparing the current branch against main, and commits the release changes on the current branch.
---

# Prepare a New Release

Prepares a release commit on the current branch by bumping the app version, adding release notes to `CHANGELOG.md` based on changes since `main`, and committing those two files.

> Do **not** create git tags, merge into `main`, or push to `origin` unless the user explicitly asks. Pushing/merging to `main` triggers `.github/workflows/release.yml`, which creates the git tag, builds and signs the app, publishes the GitHub Release, and updates the Sparkle appcast automatically.

## Steps

### 1. Pre-flight Checks & Sync `main`

1. Check branch and working tree state:
   ```bash
   git branch --show-current
   git status --short
   ```
   - **Detached `HEAD`**: Stop and ask the user which branch to check out first.
   - **On `main`**: Ask the user to confirm before proceeding, since releases are normally prepared on a working branch (e.g., `develop`) and pushing `main` triggers CI release publishing.
   - **Uncommitted changes**: Do not sweep unrelated working-tree changes into the release commit. If modified files might belong in the release, ask whether to commit them separately first.

2. Fetch the latest `main` from `origin` so comparisons reflect merged PRs (fall back to local refs if offline):
   ```bash
   git fetch origin main || true
   ```
   Use `origin/main` as `<base>` (unless local `main` exists and is strictly ahead of `origin/main`, in which case use `main`).

### 2. Inspect Changes Against `main`

1. Compare commits and diffs between `<base>` and `HEAD`:
   ```bash
   git log --oneline <base>..HEAD
   git diff --stat <base>...HEAD
   ```
   - If `<base>..HEAD` has no commits, stop and inform the user there are no unreleased changes compared to `main`.
   - Read relevant code diffs (`git diff <base>...HEAD -- GrammifyAI/`) as needed so changelog bullets accurately describe user-facing behavior rather than just raw commit titles.

2. Check for already-recorded changelog entries on the branch:
   ```bash
   git diff <base>...HEAD -- CHANGELOG.md GrammifyAI.xcodeproj/project.pbxproj
   ```
   - If an unmerged version bump commit already exists in `<base>..HEAD` and is at `HEAD` with no newer commits after it, stop and tell the user that `HEAD` already prepares that version.
   - If there are newer commits after an earlier unmerged release section in `CHANGELOG.md`, summarize only the changes not already covered in `CHANGELOG.md` (or ask the user whether to update the existing unreleased version section vs. bump again).

### 3. Determine the Target Version

1. Read the current `MARKETING_VERSION` in `GrammifyAI.xcodeproj/project.pbxproj`:
   ```bash
   grep "MARKETING_VERSION" GrammifyAI.xcodeproj/project.pbxproj
   ```
2. Choose `<NEW_VERSION>` in strict `MAJOR.MINOR.PATCH` integer format (`MINOR < 100` and `PATCH < 100`, because CI computes `CURRENT_PROJECT_VERSION = major * 10000 + minor * 100 + patch`):
   - If the user specified an exact version (e.g., `0.16.0`) or bump type (`major`, `minor`, `patch`), use that.
   - Otherwise, follow the repository's `0.x.y` versioning convention:
     - **Minor bump (`0.(X+1).0`)**: New user-facing features or notable UI/workflow improvements.
     - **Patch bump (`0.X.(Y+1)`)**: Bug fixes, small polish, or CI/build fixes.

### 4. Bump Version in `GrammifyAI.xcodeproj/project.pbxproj`

- Update **both** occurrences (`Debug` and `Release` target build configurations) of:
  ```pbxproj
  MARKETING_VERSION = <OLD_VERSION>;
  ```
  to:
  ```pbxproj
  MARKETING_VERSION = <NEW_VERSION>;
  ```
- Leave `CURRENT_PROJECT_VERSION = 1;` unchanged (CI computes and overrides `CURRENT_PROJECT_VERSION` at build time).

### 5. Update `CHANGELOG.md`

Prepend a new section immediately below `# Changelog`:

```markdown
# Changelog

## <NEW_VERSION>

* <Concise user-facing change 1>
* <Concise user-facing change 2>
```

Formatting requirements (enforced by `.github/workflows/release.yml`):
- **Exact heading**: Must be `## <NEW_VERSION>` with no `v` prefix, date, or extra text — CI extracts release notes via `awk "/^## ${VERSION}$/{found=1; next} /^## /{if(found) exit} found{print}" CHANGELOG.md`.
- **Bullet style**: Use `* ` bullets focused on user-visible features, UX improvements, and bug fixes. Omit pure housekeeping commits (such as README-only edits) unless meaningful to end users.
- **Plain text formatting**: Keep sentences clear and avoid markdown backticks or double quotes in bullets (use single quotes if quoting UI labels).

### 6. Validate

Run both checks before committing:

```bash
# 1. Confirm both Debug and Release MARKETING_VERSION lines match <NEW_VERSION>
grep -n "MARKETING_VERSION" GrammifyAI.xcodeproj/project.pbxproj

# 2. Verify CI release-note extraction outputs the expected bullets
VERSION="<NEW_VERSION>"
awk "/^## ${VERSION}$/{found=1; next} /^## /{if(found) exit} found{print}" CHANGELOG.md
```

Confirm the extracted notes are non-empty and match the new section.

### 7. Commit on the Current Branch

Stage **only** the version and changelog files and commit on the current branch:

```bash
git add GrammifyAI.xcodeproj/project.pbxproj CHANGELOG.md
git commit -m "Release <NEW_VERSION>"
```

Report the new version, changelog bullets, branch name, and commit hash to the user.
