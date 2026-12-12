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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.7.0/pooltime-1.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "ad4642f695937f063e165cdce292e45ee4bb3d24438b35a7a5b856b2d80fa5ed" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.7.0/pooltime-1.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "a3bf1b2ea4d8049f0f7bc21847106e86eba31b3df7ac77d0f1171ad5e7491d7a" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.7.0/pooltime-1.7.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "514f0b45aa29897762a85914b9f54b9d3655cbe2b97a5b9fd6f84531c329ca70" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.7.0/pooltime-1.7.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0fd9a037da841d550e46ca61f1570667269e386a8ec0efa2c6f9ee017daa5656" # sha256 filled by release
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
