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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.39.0/pooltime-1.39.0-aarch64-apple-darwin.tar.gz"
      sha256 "eb4cad09934a772a7ccbeb3154e898684d84618938731cfd00efad2e863f8b09" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.39.0/pooltime-1.39.0-x86_64-apple-darwin.tar.gz"
      sha256 "a7ba37a1add5f43eda534d0526980cde7fabf9307da30fa0508efd086a72fbdb" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.39.0/pooltime-1.39.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "10b2660c52b4edb10492c533aac99f62b0625a4bfc758e692ad2473c53dbd588" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.39.0/pooltime-1.39.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "02d9123a50d2c0c4337be1cd0bb8a90d0428167f7829100a24d4467d83e17c26" # sha256 filled by release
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
