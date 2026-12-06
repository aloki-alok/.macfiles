# System level: macOS settings and the apps Homebrew installs.
# Apply with: sudo darwin-rebuild switch --flake ~/.macfiles (the config is picked by hostname)
{ ... }:
{
  # Determinate Nix runs its own daemon and settings; nix-darwin must not fight it.
  nix.enable = false;
  nixpkgs.hostPlatform = "aarch64-darwin";
  system.primaryUser = "ryu";
  # Must match darwinConfigurations.maccy: darwin-rebuild picks the config by hostname.
  networking.hostName = "maccy";
  networking.computerName = "maccy";
  system.stateVersion = 6; # never bump: it pins defaults, not versions

  security.pam.services.sudo_local.touchIdAuth = true;

  # Values match what this Mac already had, so the first switch changes nothing.
  system.defaults = {
    CustomUserPreferences."com.superlogical.rex" = {
      "Workspace.terminalFontName" = "Hack Nerd Font Mono";
      "Workspace.terminalFontPointSize" = 16.0;
      "Workspace.terminalCursorStyle" = "block";
      "Workspace.terminalSmoothScrolling" = false;
    };
    CustomUserPreferences."com.knollsoft.Rectangle" = {
      launchOnLogin = true;
      alternateDefaultShortcuts = true;
      allowAnyShortcut = true;
      wasWelcomeDisplayed = true;
      SUEnableAutomaticChecks = true;
      windowSnapping = 1;
      subsequentExecutionMode = 2;
      gapSize = 8.0;
      moveCursorAcrossDisplays = 1;
      leftHalf = {
        keyCode = 4;
        modifierFlags = 524288;
      };
      rightHalf = {
        keyCode = 37;
        modifierFlags = 524288;
      };
      topHalf = {
        keyCode = 40;
        modifierFlags = 524288;
      };
      bottomHalf = {
        keyCode = 38;
        modifierFlags = 524288;
      };
      maximize = {
        keyCode = 3;
        modifierFlags = 524288;
      };
      center = {
        keyCode = 8;
        modifierFlags = 524288;
      };
      nextDisplay = {
        keyCode = 36;
        modifierFlags = 524288;
      };
      previousDisplay = {
        keyCode = 36;
        modifierFlags = 655360;
      };
      topLeft = {
        keyCode = 32;
        modifierFlags = 524288;
      };
      topRight = {
        keyCode = 34;
        modifierFlags = 524288;
      };
      bottomLeft = {
        keyCode = 45;
        modifierFlags = 524288;
      };
      bottomRight = {
        keyCode = 46;
        modifierFlags = 524288;
      };
      firstThird = {
        keyCode = 18;
        modifierFlags = 524288;
      };
      centerThird = {
        keyCode = 19;
        modifierFlags = 524288;
      };
      lastThird = {
        keyCode = 20;
        modifierFlags = 524288;
      };
      firstTwoThirds = {
        keyCode = 18;
        modifierFlags = 655360;
      };
      lastTwoThirds = {
        keyCode = 20;
        modifierFlags = 655360;
      };
      smaller = {
        keyCode = 27;
        modifierFlags = 524288;
      };
      larger = {
        keyCode = 24;
        modifierFlags = 524288;
      };
      restore = {
        keyCode = 9;
        modifierFlags = 524288;
      };
    };
    dock = {
      persistent-apps = [
        "/Applications/Slack.app"
        "/Applications/Google Chrome.app"
        "/Applications/Rex.app"
      ];
      autohide = true;
      autohide-delay = 0.0;
      tilesize = 58;
      show-recents = false;
      mineffect = "scale";
      expose-group-apps = true;
    };
    NSGlobalDomain = {
      AppleInterfaceStyle = "Dark";
      AppleShowAllExtensions = true;
      KeyRepeat = 2;
      InitialKeyRepeat = 15;
      ApplePressAndHoldEnabled = false; # key repeat instead of the accent popup, for vim keys
      NSAutomaticCapitalizationEnabled = true;
      NSAutomaticPeriodSubstitutionEnabled = true;
      "com.apple.swipescrolldirection" = true;
    };
    finder.FXPreferredViewStyle = "Nlsv"; # list view
    trackpad = {
      Clicking = false;
      TrackpadThreeFingerDrag = false;
    };
  };

  # /etc/zshenv resets PATH for every zsh started with a clean env (Kage probes, launchd jobs),
  # so Homebrew tools such as session-manager-plugin (ssh over AWS SSM) must be on the system PATH.
  environment.systemPath = [
    "/opt/homebrew/bin"
    "/opt/homebrew/sbin"
  ];

  homebrew = {
    enable = true;
    # A switch removes any formula, cask or tap not listed here, so `brew install` alone doesn't stick.
    onActivation.cleanup = "uninstall";
    taps = [
      # Local-only tap with a locally verified Kana build. A new Mac uses aloki-alok/tap/kana instead.
      "ryu/kana-local"
      "aloki-alok/tap"
      "smudge/smudge"
      "stripe/stripe-cli"
      "theboredteam/boring-notch"
    ];
    brews = [
      "gnupg"
      "pinentry-mac"
      "tmux"
      "mole"
      "node"
      "ffmpeg"
      "postgresql@17"
      "python@3.11"
      "podman"
      "podman-compose"
      "docker"
      "docker-compose"
      "docker-credential-helper"
      "mcp-publisher"
      "tailscale"
      "smudge/smudge/nightlight"
    ];
    casks = [
      # work
      "zed"
      "google-chrome"
      "slack"
      "notion"
      "obsidian"
      "granola"
      "postman"
      "codex"
      "drawio"
      "excalidrawz"
      "ngrok"
      "gcloud-cli"
      "session-manager-plugin"
      "temurin"
      "android-commandlinetools"
      "android-platform-tools"
      "openmtp"
      # terminal
      "rex-app"
      "iterm2"
      "warp"
      # desktop
      "rectangle"
      "dockdoor"
      "maccy"
      "macpacker"
      "macshot"
      "monitorcontrol"
      "keyboardcleantool"
      "theboredteam/boring-notch/boring-notch"
      "tailscale-app"
      # chat and media
      "telegram"
      "whatsapp"
      "spotify"
      # own tools
      "aloki-alok/tap/mcpify"
      "aloki-alok/tap/mctop"
      "ryu/kana-local/kana-local"
      # fonts
      "font-jetbrains-mono"
      "font-jetbrains-mono-nerd-font"
      "font-0xproto-nerd-font"
      "font-atkinson-hyperlegible-mono"
      "font-blex-mono-nerd-font"
      "font-cascadia-mono-nf"
      "font-comic-mono"
      "font-comic-shanns-mono-nerd-font"
      "font-commit-mono-nerd-font"
      "font-departure-mono-nerd-font"
      "font-geist-mono"
      "font-google-sans-code"
      "font-hack-nerd-font"
      "font-ia-writer-mono"
      "font-ibm-plex-mono"
      "font-intel-one-mono"
      "font-iosevka"
      "font-maple-mono"
      "font-maple-mono-nf"
      "font-monaspace-nf"
      "font-recursive-code"
      "font-roboto-mono-nerd-font"
      "font-server-mono"
      "font-source-code-pro"
      "font-victor-mono-nerd-font"
      "font-zed-mono-nerd-font"
    ];
  };
}
