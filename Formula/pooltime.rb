# frozen_string_literal: true

# Homebrew formula for pooltime; the published copy lives in chrisjenx/homebrew-tap (Formula/pooltime.rb).
# Installs the prebuilt release binary (the version is read from the URLs). After a release, run
# `packaging/homebrew/update-formula.sh <version>` to fill in the URLs and sha256s.
class Pooltime < Formula
  desc "Pool Claude Max and ChatGPT/Codex accounts behind one local endpoint"
  homepage "https://github.com/chrisjenx/pooltime"
  license "MIT"

  on_macos do
    url "https://github.com/chrisjenx/pooltime/releases/download/v1.43.0/pooltime-1.43.0-aarch64-apple-darwin.tar.gz"
    sha256 "d8e382ed9be381baff933e64388eb733c87d818d90e14f952ef9aa3f0f6a511a" # sha256 filled by release

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.43.0/pooltime-1.43.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0d849fa8f4be215d0e9729d702e467ae3279ebd3427d725439a33665fb8c2327" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.43.0/pooltime-1.43.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "055329fbe639fc5282969a88c6d093f717e0495aa495848505932048402dcaa1" # sha256 filled by release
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
