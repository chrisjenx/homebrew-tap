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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.8.1/pooltime-1.8.1-aarch64-apple-darwin.tar.gz"
      sha256 "3a32a68ee9f1231187b280b114cb889150150a978ab6ef611697eb53f6f7774a" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.8.1/pooltime-1.8.1-x86_64-apple-darwin.tar.gz"
      sha256 "6410d3b0e70c8790b762fe9bf58b262e301d67ae94e141aec85e0405787541eb" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.8.1/pooltime-1.8.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2124d60ea541faebd50e2115e0b3298baadc65a08a20c58db9172c3c212598bb" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.8.1/pooltime-1.8.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f3b5d4f236bd5ce75f8fa7b1754e7310a72e98fb57a0394a0b2052bd9188056f" # sha256 filled by release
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
