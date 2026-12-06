# Copilot review skills

Private GitHub Copilot agent skills adapted from [review-skills](https://github.com/mosadev/review-skills), originally by Ahmed Mohammed (amElnagdy), MIT.

## Install

Clone this private repository with your authenticated GitHub account. From its root run:

    bash scripts/install.sh /path/to/target-repo

On Windows PowerShell:

    ./scripts/install.ps1 -Target C:/path/to/target-repo

Review and commit the copied .github/skills directories in each target repository. Existing skills are not overwritten. Use a Copilot agent surface supporting repository agent skills and terminal access. Install and authenticate gh; babysit also needs bash and jq (Git Bash or WSL on Windows).

Ask Copilot: "Use debate-review to review PR #123 without posting" or "Use babysit-pr to handle review findings on PR #123."

The debate adaptation uses host agent capabilities instead of the upstream delegate-skills runtime. Independent models are not guaranteed; single-agent fallback is explicitly labeled. This is not an integration with automatic GitHub Copilot code review. No automatic merging or cross-repository deployment. Live Copilot execution must be verified in your environment.

[GitHub agent skills documentation](https://docs.github.com/en/copilot/concepts/agents/about-agent-skills).
