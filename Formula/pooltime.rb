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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.32.2/pooltime-1.32.2-aarch64-apple-darwin.tar.gz"
      sha256 "9861672403374af90850d0c63e4b2677fb2493243e749e80ef87afae893d0932" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.32.2/pooltime-1.32.2-x86_64-apple-darwin.tar.gz"
      sha256 "1e689bf8e4188b21567dd1a1c7bcab09331662ddbb9a376c50e5e3ef0c07d03e" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.32.2/pooltime-1.32.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d3eaa0210f60487b1da295bec71d3337d33568f281eaeec3aea61d240bd4a05f" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.32.2/pooltime-1.32.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c30f1a3b5ddd9bd8d0fd60ec79768c97b244c66ef634a961b6b5511b410efb99" # sha256 filled by release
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
