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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.26.0/pooltime-1.26.0-aarch64-apple-darwin.tar.gz"
      sha256 "c8c0e53c150005e8f6640774a6ac597ea77732c7a04ae0f52512d1b0951f5533" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.26.0/pooltime-1.26.0-x86_64-apple-darwin.tar.gz"
      sha256 "06bcf7208bd0da4b762b615b15ca4fef658698541431be52f6562620f4cfe9e9" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.26.0/pooltime-1.26.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ab87287d4936b163df33aadc66c2b7760f8eeb946203207f434f3a1c50106e48" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.26.0/pooltime-1.26.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2e3726815d848520d893f1dcfc06e70abef8f10bb010a93b80700b9997624062" # sha256 filled by release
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
