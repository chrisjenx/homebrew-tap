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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.32.0/pooltime-1.32.0-aarch64-apple-darwin.tar.gz"
      sha256 "562cc75db14b977a32ff35646cba962aa28a5a92ec54c394c3744e452b473e73" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.32.0/pooltime-1.32.0-x86_64-apple-darwin.tar.gz"
      sha256 "3631cb6422d42f8697935d1315c9a79f019bbc88b27bd1e06a0804de83519d22" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.32.0/pooltime-1.32.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "89bad9caae9311e26bef799a5a159c8b0d87ab17faa1a1c5532de8cf2d755bbe" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.32.0/pooltime-1.32.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "213ab4616422a92abae30c77be729f6803fdea2274f2974ee005de5baa0f5aa9" # sha256 filled by release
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
