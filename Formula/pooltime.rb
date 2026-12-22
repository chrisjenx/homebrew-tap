# frozen_string_literal: true

# Homebrew formula for pooltime; the published copy lives in chrisjenx/homebrew-tap (Formula/pooltime.rb).
# Installs the prebuilt release binary (the version is read from the URLs). After a release, run
# `packaging/homebrew/update-formula.sh <version>` to fill in the URLs and sha256s.
class Pooltime < Formula
  desc "Pool Claude Max and ChatGPT/Codex accounts behind one local endpoint"
  homepage "https://github.com/chrisjenx/pooltime"
  license "MIT"

  on_macos do
    url "https://github.com/chrisjenx/pooltime/releases/download/v1.55.0/pooltime-1.55.0-aarch64-apple-darwin.tar.gz"
    sha256 "028f579ac325b1b3f57361ff2bfbe6341cb7e13724e51214a654967597d68930" # sha256 filled by release

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.55.0/pooltime-1.55.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f3dffe8f63a9c03612b89b7edfcfa1275e690ee94de0962ef9073ab8f9d4e20d" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.55.0/pooltime-1.55.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "03d58243ceb36d1b7175d60f0b6c0d9d4a0d4e51a793e50a4f41ade4b66a3bcc" # sha256 filled by release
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
