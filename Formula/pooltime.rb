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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.21.0/pooltime-1.21.0-aarch64-apple-darwin.tar.gz"
      sha256 "a08181c2b3ce2993c038a8e6fca20f202f66dff2da2b4e1eb8da4963f8100c25" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.21.0/pooltime-1.21.0-x86_64-apple-darwin.tar.gz"
      sha256 "67d1b239fd2c6fd6b2a5a3295b1c66438708614cb32015a6aa16c1e80a401732" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.21.0/pooltime-1.21.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "12952f0ede26781147c47c25de71cab89cb74c1467b57369ad7c7f1e80056aae" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.21.0/pooltime-1.21.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e66a0333333f81347455b80e9b324cbe2f0cdaa98a545cb8c699b2a692570c29" # sha256 filled by release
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
