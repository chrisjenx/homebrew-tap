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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.28.0/pooltime-1.28.0-aarch64-apple-darwin.tar.gz"
      sha256 "bd78fbd3bf2165951f60ca874a94f11d2edffb05fbf2615141e680ece36adedf" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.28.0/pooltime-1.28.0-x86_64-apple-darwin.tar.gz"
      sha256 "484996ceb390a58b918f81174070b110ff96d359c1a5bdba7ea4d6391b2eadda" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.28.0/pooltime-1.28.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "74fc91adb335fdb115907f7803d188e903dd80e05a1bcff786c2223640f2625a" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.28.0/pooltime-1.28.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b4263f2e5a66dc14e893f3bf054d7bd48f995ac7ab44a7d5ea7db1a11dab621c" # sha256 filled by release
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
