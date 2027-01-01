# AI harness to enables models hot-swap

If you keep conversations context out of your favourite model - you can resume where you left off in any other model.
This way you can experiment with different LLMs (local open-weight including) or optimize subscriptions use.

# What this feature does

Adds pre-configured agents instructions forcing almost any AI to store conversations' contexts in the project .MD files ('./.ai_context/').

The instructions are added to the project root by the `ai-harness-apply` script:

- If a file (e.g. 'AGENTS.md', 'CLAUDE.md') is missing, it gets created.
- If a file already exists, the harness content is appended to its end. Your content is kept.
- Each added block is enclosed in marker comments with the feature version (e.g. `<!-- ai-harness:begin AGENTS.md 1.0.3 -->` ... `<!-- ai-harness:end AGENTS.md 1.0.3 -->`). Don't remove or edit them.
- If the block was added by an older feature version, it gets replaced with the new one. **Your edits inside of the block are lost at this point**, so keep your own content outside of the markers.
- If the block has the same version, or the file already contains the same content without markers, nothing changes. So the script is safe to run many times.

You can also run it manually inside the container: `ai-harness-apply [project_dir]` (current directory by default).

# How to use

1. Create standard Devcontainer (.devcontainer/devcontainer.json + Containerfile) setup as usual. For example, you can use templates from [VSCode devcontainer](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers) extension.
2. Open newly created 'devcontainer.json' and add there the following commands:
```
{
...
"features": {
    "ghcr.io/dimskiy/ai-container-harness/ai-harness:latest": {}
},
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
    "source=ai-harness-gemini,target=/home/<container_user>/.gemini,type=volume"
],
...
```

5. **[optional]** If you don't want to share conversations' contexts (e.g. in public/team projects), add their folder to the project's '.gitignore':
```
.ai_context/
```

# Troubleshooting

**Podman: container fails to start with `mkdir: cannot create directory '/tmp/.X11-unix': Permission denied`**

With some Podman versions (seen with 5.8.10), '/tmp' is not writable for non-root users after devcontainer features are installed. Add to 'devcontainer.json' and rebuild the container:
```
...
"runArgs": ["--tmpfs", "/tmp:rw,exec,mode=1777,notmpcopyup"],
...
```
This keeps '/tmp' in memory, so its content is lost when the container stops.
