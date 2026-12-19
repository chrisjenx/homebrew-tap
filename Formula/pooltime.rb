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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.23.0/pooltime-1.23.0-aarch64-apple-darwin.tar.gz"
      sha256 "633376e95bc02059a2c56200b8d3e3c088becba369cbe1003c4567a55297cdf0" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.23.0/pooltime-1.23.0-x86_64-apple-darwin.tar.gz"
      sha256 "ec446ec995ff75e5c5c6a092fbbc9765f4c55a5c771b355f93b45c7252408bec" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.23.0/pooltime-1.23.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "506b8cc6cd4b56c2bf4cfeb4f88eab51b8c5e95714021ccdca65f2eca95a9086" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.23.0/pooltime-1.23.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e984eaea90d9c5c1abb395d5a2e9b179b4feacb3caa053eb9a2643092a2b3032" # sha256 filled by release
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
