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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.15.0/pooltime-1.15.0-aarch64-apple-darwin.tar.gz"
      sha256 "314f198f175bfc7bbc9ded312fb7d9a290966dcb0d9077b572715170073cbafc" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.15.0/pooltime-1.15.0-x86_64-apple-darwin.tar.gz"
      sha256 "92dc3f288a490c2fbd497c5de0fda03ea5e7c628ed990cd4635cd947f4bb39ba" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.15.0/pooltime-1.15.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "241060cb5f8a2a925f422c7d708d25ccef291202b32d7ece4c104ac9ea5aabce" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.15.0/pooltime-1.15.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "851f0511fb88aef989a0a2830252520d23c51a167f7636075cec84aaddb8fafc" # sha256 filled by release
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
