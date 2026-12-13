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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.9.0/pooltime-1.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "646ed4a3b5f3cae6fc536cfc3cd7f908bf32e13263e5c66c935116582e4a7965" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.9.0/pooltime-1.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "3357033b694c2b43bf5663242d3a54c5fef7650f459ec9e5dba8f6e8b9437ae8" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.9.0/pooltime-1.9.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f9a8ef6733310d980f27969fc210aa8fdd639af9c8f81f21eab0905ce787fb3c" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.9.0/pooltime-1.9.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "50e8d2b74d0cf467baea5a14c0c3f66b4a63cac672401f692a1f3a20338936c3" # sha256 filled by release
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
