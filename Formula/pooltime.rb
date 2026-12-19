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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.20.0/pooltime-1.20.0-aarch64-apple-darwin.tar.gz"
      sha256 "8e49c03adcf4364d9bf416610c43c685e000ac3dd79a0a9ef76ca19e7984b73c" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.20.0/pooltime-1.20.0-x86_64-apple-darwin.tar.gz"
      sha256 "dae7b8618f841ab1669a82e47a430122433f242b1d9c7cf3b14e4816b8750c7d" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.20.0/pooltime-1.20.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5b345c1b24ac81acf68fc5a3b2cd93416b44c0765a4f506753dc4318a68ac446" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.20.0/pooltime-1.20.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "54286486a4704a5066c17e4fe72816b71216254a0478f677341ad5597275effa" # sha256 filled by release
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
