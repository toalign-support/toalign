# Code signing policy

## Project

**ToAlign-B** is an open-source Windows remote-assistance client maintained in
this public GitHub fork of RustDesk, licensed under AGPL-3.0-only. We are a small
team providing remote assistance to our own customers. This repository and its
releases contain ToAlign-B only; we do not sign any third-party software.

## Signing service

We apply to the **SignPath Foundation** free code-signing program for open-source
projects. Approved artifacts are signed through SignPath.io's GitHub connector
using a publicly trusted Authenticode certificate issued to SignPath Foundation.
The signing key is held by SignPath, not in this repository or on our build
machines.

**Free code signing provided by SignPath.io, certificate by SignPath Foundation.**

## What is signed

Only artifacts built by this project from the source in this public repository
are submitted for signing:

- The Windows x64 ToAlign-B installer (`ToAlign-B-Setup-*.exe`).
- Its own executable (`ToAlign-B.exe`) and our compiled `librustdesk.dll`, when
  they are submitted as release artifacts to SignPath.
- Additional PE files in the same release bundle may be signed by the same
  SignPath signing policy only if they are part of this project's own build.

We do not sign RustDesk official binaries, third-party tools, bundled Rust /
Flutter / vcpkg dependency binaries we did not compile, or any file uploaded by
outside contributors without review.

## Build and release controls

- Releases start from a commit on the protected default branch of this
  repository and a version tag created by a project maintainer.
- Signing requests are submitted only by a GitHub Actions workflow running on
  GitHub-hosted runners in this repository.
- Every signing request requires manual approval by a listed project maintainer
  in SignPath; a push to the repository does not automatically sign a release.
- Maintainers enable multi-factor authentication on GitHub and SignPath.
- Force pushes and deletion of release tags are prohibited. Changes to workflow
  or signing configuration require maintainer review.
- Before publishing, we verify Authenticode status with SignPath's signed
  artifact and `signtool verify /pa /fd SHA256`, record the SHA-256 hash in the
  release notes, and publish only the signed installer for general use.
- If a release is compromised, erroneous, or violates this policy, we will not
  distribute it as signed and will ask SignPath to revoke the signing request
  and take down affected release assets.

## What signing does and does not mean

Signing verifies that the binary was submitted for signing by this project and
has not been modified after signing; it is not a warranty that the software has
no defects or is suitable for every purpose. A newly established publisher may
still need to build SmartScreen reputation over time. We never promise users
that signed software can bypass security warnings or antivirus controls.

## Private reporting

Please report security vulnerabilities via GitHub's private vulnerability
reporting/security advisory feature for this repository.

## Team roles and privacy

The project currently has a single maintainer/owner, GitHub user
[@toalign-support](https://github.com/toalign-support), who acts as author,
committer, reviewer and signing approver. No other person has write or approval
permissions initially. Every maintainer and approver must have
MFA enabled on GitHub and SignPath before signing is enabled. Any future
committer/reviewer/approver must be added explicitly with least privilege.

Privacy policy: [PRIVACY.md](PRIVACY.md). Our installer displays this notice
before installation. Authorized access to the project repository for reviewers
is handled by the repository owner [@toalign-support](https://github.com/toalign-support).
