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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.26.1/pooltime-1.26.1-aarch64-apple-darwin.tar.gz"
      sha256 "7b1225d1cd8d7edf7ce45928bf9ad6356d4bffc75a66467744c3afa54059b5c6" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.26.1/pooltime-1.26.1-x86_64-apple-darwin.tar.gz"
      sha256 "d0183e17e5eb26be8f3fe0f356a186a44ac4cdae3ffa166ad3dc3901c79c793f" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.26.1/pooltime-1.26.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7af035f6e1604c85eb73d07ac562c75a717b930ff0341e365d7d2588fa4e435e" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.26.1/pooltime-1.26.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "af86946c400237eee29db28bb8f8f5f5537163f6fffd86a76c3a32f50fc966d1" # sha256 filled by release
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
