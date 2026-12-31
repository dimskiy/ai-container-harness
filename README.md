# AI harness to enables models hot-swap

If you keep conversations context out of your favourite model - you can resume where you left off in any other model.
This way you can experiment with different LLMs (local open-weight including) or optimize subscriptions use.

# What this feature does

Adds pre-configured agents instructions forcing almost any AI to store conversations' contexts in the project .MD files ('./.ai_context/'). It is recommended to add this path to './.gitignore' for public/team projects.

# How to use

1. Create standard Devcontainer (.devcontainer/devcontainer.json + Containerfile) setup as usual. For example, you can use tempolates from VSCode devcontainer extension.
2. Open newly created 'devcontainer.json' and add there the following commands:
```
{
...
"features": {
    "ghcr.io/dimskiy/devcontainer-features/ai-container-harness:1": {}
},
"postCreateCommand": "ai-harness-apply \"${containerWorkspaceFolder}\""
...
}
```

3. **[optional]** You can also add your favourite plugins/AI extensions straight to VSCode devcontainer config. Add your favourite plugins in 'devcontainer.json' using the format (I used Claude Code & Google Antigravity as an example):
```
...
"customizations": {
    "vscode": {
      "extensions": [
        "anthropic.claude-code",
        "Google.google-antigravity"
      ]
    }
  }
...
```

4. **[optional]** If you want to keep AI tokens in place after devcontainer rebuilds, make sure you added in 'devcontainer.json' volume mounts accordingly:
```
...
"mounts": [
    "source=ai-harness-claude,target=/home/<container_user>/.claude,type=volume",
    "source=ai-harness-gemini,target=/home/<container_user>/.gemini,type=volume",
],
...
```