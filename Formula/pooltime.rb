# frozen_string_literal: true

# Homebrew formula for pooltime; the published copy lives in chrisjenx/homebrew-tap (Formula/pooltime.rb).
# Installs the prebuilt release binary (the version is read from the URLs). After a release, run
# `packaging/homebrew/update-formula.sh <version>` to fill in the URLs and sha256s.
class Pooltime < Formula
  desc "Pool Claude Max and ChatGPT/Codex accounts behind one local endpoint"
  homepage "https://github.com/chrisjenx/pooltime"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.25.0/pooltime-1.25.0-aarch64-apple-darwin.tar.gz"
      sha256 "d304d92635bdc9d8c2b92a606cd0bd7408cd363c9a0272703fb9a2a2142ce19e" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.25.0/pooltime-1.25.0-x86_64-apple-darwin.tar.gz"
      sha256 "bf94993cceb740717d6517a3a1d88f77a1100c5892ac9d69bb4e4c8b5fb34b48" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.25.0/pooltime-1.25.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e82b26ce3c4c0785e0c39f34abd04d7c56b7c645d36be9bb072a99459a245060" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.25.0/pooltime-1.25.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "26a066b010b19ccafa366b2af052ce87c6a98551b9c904ba94040fb732f02914" # sha256 filled by release
    end
  end

  def install
    bin.install "pooltime"
  end

  def caveats
    <<~EOS
      Finish with the setup wizard (accounts, background service, Claude Code profiles):
        pooltime setup

      Run the daemon either with `pooltime service install` (what `pooltime setup` offers)
      or with `brew services start pooltime`, not both: they would compete for the same port.

      Recommended on macOS, for notifications that open the dashboard when clicked:
        brew install terminal-notifier
    EOS
  end

  service do
    run [opt_bin/"pooltime", "serve"]
    keep_alive true
    log_path var/"log/pooltime.log"
    error_log_path var/"log/pooltime.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pooltime --version")
  end
end
