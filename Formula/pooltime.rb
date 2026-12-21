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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.40.0/pooltime-1.40.0-aarch64-apple-darwin.tar.gz"
      sha256 "8bde6d37ba9739ba129e95d255b933953f15b08471bc13a4efdf5ce5f497d09c" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.40.0/pooltime-1.40.0-x86_64-apple-darwin.tar.gz"
      sha256 "bf0bbb3ed4f2a620db7403894715a58f4ab3abf7162d98843b16bf6d0a912b66" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.40.0/pooltime-1.40.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "26b77e7fee5dfbc788d3c0abb4023792fb689b389433a8bb7e59f09035a0dbc7" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.40.0/pooltime-1.40.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e6310c72b580c0c803b3c6a68430084a655f3de1a19706d9cd4d4eecdc33b119" # sha256 filled by release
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
