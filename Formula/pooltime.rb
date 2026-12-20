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
      sha256 "fb43d36deb4c518c457f2466c3d49d0af6878c32e75725ba67783b633d9d4b15" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.32.0/pooltime-1.32.0-x86_64-apple-darwin.tar.gz"
      sha256 "12314e0462d9cc3e59e079a4153ccc30ac6cd162575b370122f966fbed0e65d1" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.32.0/pooltime-1.32.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6a2b5309ec797d8f343b75d70255cb345a47b3098dd4ff9ba0d899ca113825bb" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.32.0/pooltime-1.32.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a37d3d31b0a305dd3f865bdc031c8ec52414dc97f32c86f78eb89dc4c162ca8b" # sha256 filled by release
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
