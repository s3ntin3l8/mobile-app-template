# CLAUDE.md — Mobile App Template

Guidance for Claude Code (claude.ai/code) and AI coding assistants working in this repository.

## Guidelines

- **PR & Issue Templates:** Fill [`.github/pull_request_template.md`](.github/pull_request_template.md) and [`.github/ISSUE_TEMPLATE/issue-blueprint.md`](.github/ISSUE_TEMPLATE/issue-blueprint.md). See [`CONTRIBUTING.md`](CONTRIBUTING.md) for pre-PR checklist.
- **Review Thread Resolution:** Hermes/human review threads require two API calls to resolve:
  ```sh
  # 1. Reply to inline comment (REST)
  gh api repos/<owner>/<repo>/pulls/<PR>/comments/<comment_id>/replies -f body="Fixed in <sha>"
  # 2. Resolve thread (GraphQL)
  gh api graphql -f query="mutation { resolveReviewThread(input: {threadId: \"<thread_id>\"}) { thread { isResolved } } }"
  ```

## Commands

```sh
# Pre-PR Gates & Testing
make check           # lint + test (run before opening a PR)
make test            # run go core unit tests
make lint            # pre-commit on all files + go vet
make android         # assemble android debug build
make android-test    # android unit tests + release compile
```

CI builds and tests Android on every pull request; `make check` does not, so run `make android android-test` after changing `android/`.

## Architecture & Responsibilities

| Subsystem | Responsibility |
|---|---|
| `core/` | Shared Go engine (BLAKE3/FastHash, offline SQLite `queue.db`, HTTP uploader client) |
| `android/` | Android application (Kotlin, Jetpack Compose, MediaStore observers, WorkManager) |
| `ios/` | iOS application (Swift, SwiftUI, PhotoKit, NSURLSession) |

## Key Invariants

1. **Offline Queue Persistence:** All ingest intent and events are durably recorded in `queue.db` before network dispatch.
2. **Cryptographic Checksum Verification:** Full hashes are computed using BLAKE3-256 (64 hex characters).
3. **Safe Storage Reclaim:** Local files are never deleted for storage reclaim unless the remote server confirms verified archival.

## File size

No source or test file may pass 1200 code lines (blank and comment-only lines excluded; tests count). Files already over the limit are recorded in `.filelength-baseline.json` and may only shrink: put new code in a sibling file and never raise a baseline entry. After splitting a baselined file, run `filelength -update` (install a [release](https://github.com/s3ntin3l8/filelength/releases), or `go run github.com/s3ntin3l8/filelength/cmd/filelength@v0.4.0 -update`). The check runs as the `filelength` pre-commit hook and as the `file-length` CI job, which also refuses an added or raised baseline entry. A new project starts with an empty baseline; keep it that way.
