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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.26.2/pooltime-1.26.2-aarch64-apple-darwin.tar.gz"
      sha256 "d3814554c4e17e7accfc3249d9e7ecc074fee4b66bb772b5fefff7247058856c" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.26.2/pooltime-1.26.2-x86_64-apple-darwin.tar.gz"
      sha256 "a6d159b8104eaf3cd5dbdc0da534547c7b748704cdfcf2eceda2bb541c70152b" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.26.2/pooltime-1.26.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0fe4628dcdbcf39c8f39580a1cf9ec84c78b61a3b684041833d7a93bf9e9bff5" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.26.2/pooltime-1.26.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6c2bf434933b8d6fee1de7479425a26cdcada59e548870d1dbc192ccd58c72cd" # sha256 filled by release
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
