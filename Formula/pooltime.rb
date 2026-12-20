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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.33.0/pooltime-1.33.0-aarch64-apple-darwin.tar.gz"
      sha256 "018d32164c2a3ab85dcd2c33bf3221eb00cf89fc4d2743b7b10acda16073b00d" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.33.0/pooltime-1.33.0-x86_64-apple-darwin.tar.gz"
      sha256 "0a9650bd14dc8bf3b3701200c033426c38c20ecafb89e95afcd5aed2f7f158ee" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.33.0/pooltime-1.33.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "688280f3e6e86471ee621b8f1024898ad72510554384e1a52c32ff5f5ffe6746" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.33.0/pooltime-1.33.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "41da731609ed09718be94868f1d275d6580ee65c9066c044f1d660911757ed44" # sha256 filled by release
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
