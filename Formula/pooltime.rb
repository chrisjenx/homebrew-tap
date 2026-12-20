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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.32.1/pooltime-1.32.1-aarch64-apple-darwin.tar.gz"
      sha256 "790cd7f9a93b351af0f10524b6156db759f4f86ed7305aae0a13c1d7b3e0ff4d" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.32.1/pooltime-1.32.1-x86_64-apple-darwin.tar.gz"
      sha256 "c8c03ddd780908d2ecb032098965993390f3a5ec61d49b0e154406710a2dee77" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.32.1/pooltime-1.32.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "42f6dff79692f5c0efdcde13c27982b8c5d098696cb9323aadc54721ec44cf2f" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.32.1/pooltime-1.32.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7accb0c2d5461e638741e7cb02f8b8095f3b8d4709842b7b23c7e3040d547ad9" # sha256 filled by release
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
