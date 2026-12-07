{
  "name": "Terminal + Browser",
  "image": "https://microsoft.com",
  "features": {
    "ghcr.io/devcontainers/features/desktop-lite:1": {}
  },
  "postCreateCommand": "sudo apt-get update && sudo apt-get install -y firefox-esr",
  "forwardPorts":,
  "portsAttributes": {
    "6080": {
      "label": "Screen",
      "onAutoForward": "openBrowser"
    }
  }
}
