mkdir -p .devcontainer && cat << 'EOF' > .devcontainer/devcontainer.json
{
  "name": "Linux Desktop",
  "image": "https://microsoft.com",
  "features": {
    "ghcr.io/devcontainers/features/desktop-lite:1": {
      "password": "rupesh",
      "webPort": "6080"
    }
  },
  "forwardPorts":,
  "portsAttributes": {
    "6080": {
      "label": "Desktop Screen",
      "onAutoForward": "openBrowser"
    }
  },
  "postCreateCommand": "sudo apt-get update && sudo apt-get install -y epiphany-browser vlc mousepad"
}
EOF
git add .devcontainer/devcontainer.json && git commit -m "Add auto-start Linux desktop" && git push
