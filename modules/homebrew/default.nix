{ ... }:
{
  homebrew = {
    enable = true;

    onActivation = {
      autoUpdate = true;
      upgrade = true;
      cleanup = "zap";
    };

    caskArgs = {
      appdir = "/Applications";
    };

    brews = [ ];

    casks = [
      "1password"
      "appcleaner"
      "chatgpt"
      "claude"
      "claude-code"
      "cmux"
      "codex"
      "codex-app"
      "docker-desktop"
      "firefox"
      "ghostty"
      "google-chrome"
      "microsoft-teams"
      "slack"
      "typeless"
      "vercel" # Vercel CLI (nixpkgs未収録)
      "visual-studio-code"
      "zoom"
    ];
  };
}
