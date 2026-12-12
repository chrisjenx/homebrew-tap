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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.6.0/pooltime-1.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "e22a8e53fc99b04698e4f70c8f869a23d21478bbcd666ad691e19adf6fe058c2" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.6.0/pooltime-1.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "68b8f97c1f621e64f96075b6f02bf617c025d8c8c17cf6360a63a42cd0513fdf" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.6.0/pooltime-1.6.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b31fd0f2409128535fba5d6bba9bb1898820c2c089517f775273bf1e41259cdb" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.6.0/pooltime-1.6.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "55fd0f7a5cf5fe0406b435b44bbfa183a3bc144c35e24e280221fc43b2b40205" # sha256 filled by release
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
