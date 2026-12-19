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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.27.0/pooltime-1.27.0-aarch64-apple-darwin.tar.gz"
      sha256 "36d624ff6345a8915167ca111f6bf0e4c7edead1ee25b8d1bea16c233a134685" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.27.0/pooltime-1.27.0-x86_64-apple-darwin.tar.gz"
      sha256 "260000b62a8411dff506d4bea2e9c32711963558b8410293cdd3ff8206571a45" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.27.0/pooltime-1.27.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d57988cbd238ca48377b701165f0fceb06ca7cc219de98bfadf4045cedb716c5" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.27.0/pooltime-1.27.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9cf1fb09c32b90133b9cf5381cc0fbf403d3b763a2c11e82a599fb34e583a60e" # sha256 filled by release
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
