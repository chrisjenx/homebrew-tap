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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.38.0/pooltime-1.38.0-aarch64-apple-darwin.tar.gz"
      sha256 "f33069cb20044ec93bb815880340ceced152586de419f90aa6f76322af0795f8" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.38.0/pooltime-1.38.0-x86_64-apple-darwin.tar.gz"
      sha256 "9c008c1eb7b095cf5586bfc1e8e3332c2e845d5b86150f4a2b5b6f5837813153" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.38.0/pooltime-1.38.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2c70b305f0349886ad6cedf1503a7a7e3b26443b390802aeeddc6bf347d2929b" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.38.0/pooltime-1.38.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9f779e55f296693d3c508e19e12981e8d5c9b9ada2d75f5055607d4f95d8cbc4" # sha256 filled by release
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
