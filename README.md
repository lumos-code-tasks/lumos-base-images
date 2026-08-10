# lumos-base-images

Builds and publishes `ghcr.io/lumos-code-tasks/task-python` — the pinned devcontainer
base image used by every expert task repo (Codespaces **and** CI verification run the
same image, which is what makes "works in the expert's codespace" reproducible).

- Tags are **immutable** (`3.12-v1`, `3.12-v2`, …). The publish workflow refuses to
  overwrite an existing tag. Bump the tag and update the template's
  `.devcontainer/devcontainer.json` to roll a new environment.
- The **package must be public** (Settings → Packages → task-python → Change visibility)
  so expert codespaces and CI pull it with zero credentials. It contains only a Python
  toolchain — no Lumos IP.
- This repo is deliberately **not** the task template: template workflow files get
  copied into every generated task repo, and an image-publish workflow must not be.
