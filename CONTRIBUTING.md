# Contributing Guide

## Branching & Commit Guidelines

- **Branch off the latest remote default branch, never off your local one:**
  ```sh
  git fetch origin && git checkout -b feat/my-feature origin/main
  ```
- **No direct commits to `main`:** All changes must go through pull requests.
- **One Issue = One PR:** Keep PR scopes aligned strictly with the issue blueprint.

## Reviews

This template ships no automated review. Review your own diff before opening a
pull request, and resolve every review thread before merging.
