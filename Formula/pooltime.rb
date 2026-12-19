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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.24.0/pooltime-1.24.0-aarch64-apple-darwin.tar.gz"
      sha256 "96a620f05d1ab660d3b6de81b6f40fec948a82535b0acdcba2a35a96c89f44ec" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.24.0/pooltime-1.24.0-x86_64-apple-darwin.tar.gz"
      sha256 "51871ae31b0bd0c526887b416c0f16946bed076ed9d73cd2d334ef55aefb85c9" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.24.0/pooltime-1.24.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "29f657d4b6dcecf7edd58264bd5092962d933474fb794d3ca0ba7edddaf7b4b6" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.24.0/pooltime-1.24.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4668c51dc90aab1dcd3ebe20141d23a45f436210f1d4f33d239b8dc35bc54278" # sha256 filled by release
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
