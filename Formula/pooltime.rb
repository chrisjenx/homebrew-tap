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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.13.1/pooltime-1.13.1-aarch64-apple-darwin.tar.gz"
      sha256 "80586fe532ff9a7aba93356ae4d6fbf816faccd31f2601f6394790deffe8f2ea" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.13.1/pooltime-1.13.1-x86_64-apple-darwin.tar.gz"
      sha256 "19e10c5651710b137aee06974b22472d3d693f95c262503cb358ea30c822739e" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.13.1/pooltime-1.13.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "def0a1a7d3565e20e2801887a8963cdb93de6057538ea1eae2bf3b6bf650c0b3" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.13.1/pooltime-1.13.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "54cdf2f56103270a1537f00ffdc1ff23f028f2ffc1d3a879d8e38a2652412333" # sha256 filled by release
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
