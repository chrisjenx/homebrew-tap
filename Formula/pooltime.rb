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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.22.1/pooltime-1.22.1-aarch64-apple-darwin.tar.gz"
      sha256 "b756335c9d33634d602e827ad5991f4b983ef0966abc2b1fc22228f0c919997f" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.22.1/pooltime-1.22.1-x86_64-apple-darwin.tar.gz"
      sha256 "7a083e696a05badbc2bc1426ebc932e7ca584e1db987a008f23c035ffc607c25" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.22.1/pooltime-1.22.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fb9a9014165f21b30c3ca4d712b63783189d0eab29ec644337de32cf9a89eb34" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.22.1/pooltime-1.22.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "47f4a6b9f6e585d31e08d86f570989cf16c7d200e8fdb1504f8b44aeea0dd22e" # sha256 filled by release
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
