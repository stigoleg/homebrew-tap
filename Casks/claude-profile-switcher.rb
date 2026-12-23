# Homebrew cask for Claude Profile Switcher.
#
# This file is the source of truth for stigoleg/homebrew-tap
# Casks/claude-profile-switcher.rb. When a release is published, cask.yml
# renders it into the tap with the release's `version` and
# `sha256` (requires the TAP_GITHUB_TOKEN secret; see
# .github/workflows/cask.yml). Edit stanzas and caveats here, not in the tap.
cask "claude-profile-switcher" do
  version "2.1.0"
  sha256 "c28ae4a72509d785fb9099cccc7f650f74e7d1e7f37f81c174cddf28b7ea8f6c"

  url "https://github.com/stigoleg/claude-account-switch/releases/download/v#{version}/ClaudeProfileSwitcher-#{version}.zip"
  name "Claude Profile Switcher"
  desc "Menu-bar app for switching between multiple Claude accounts (Desktop + CLI)"
  homepage "https://github.com/stigoleg/claude-account-switch"

  auto_updates true
  depends_on macos: :sonoma

  app "Claude Profile Switcher.app"

  caveats <<~EOS
    Version 2 migrates legacy profiles only after creating a verified APFS
    copy-on-write backup. Profile data is intentionally retained when the cask
    is uninstalled; use Settings → General → Turn Off in the app first.
  EOS
end
