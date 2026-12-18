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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.19.0/pooltime-1.19.0-aarch64-apple-darwin.tar.gz"
      sha256 "6db6b93246625c6a1151e91e4f27da19b08b4c0028ef2706bca3ba87a03d47c5" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.19.0/pooltime-1.19.0-x86_64-apple-darwin.tar.gz"
      sha256 "4424ac8d07bffaa44646510bda4eaae5cd108d4abaa13f8468189c38d4733b37" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.19.0/pooltime-1.19.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e616b5196b2726f650877262df27f9eb18105c9b0a04c993c68f929c5504c140" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.19.0/pooltime-1.19.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "73b1a27a143a2ffabd76457502b31b15126d26c49ec841a6cec20c7f77704884" # sha256 filled by release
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
