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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.31.0/pooltime-1.31.0-aarch64-apple-darwin.tar.gz"
      sha256 "cebcab26201b4c48d21c199836f8d264743b1b76aa8be8c44b28fa72621abc47" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.31.0/pooltime-1.31.0-x86_64-apple-darwin.tar.gz"
      sha256 "e2905bddff263a59d8823c91bb835643c9ba4c938c9eab07c9f63c7520929e2c" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.31.0/pooltime-1.31.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "dbe65cf534cce042d10c5eec1e83d8ca315bbf925d723e4770aa83533d364604" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.31.0/pooltime-1.31.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6b3b2ea54015a595645296108a9562e2d6ce0579bf1a7c6f8dc8d7967aa09e05" # sha256 filled by release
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
