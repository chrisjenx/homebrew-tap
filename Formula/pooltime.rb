# frozen_string_literal: true

# Homebrew formula for pooltime; the published copy lives in chrisjenx/homebrew-tap (Formula/pooltime.rb).
# Installs the prebuilt release binary (the version is read from the URLs). After a release, run
# `packaging/homebrew/update-formula.sh <version>` to fill in the URLs and sha256s.
class Pooltime < Formula
  desc "Pool Claude Max and ChatGPT/Codex accounts behind one local endpoint"
  homepage "https://github.com/chrisjenx/pooltime"
  license "MIT"

  bottle do
    root_url "https://github.com/chrisjenx/pooltime/releases/download/v1.79.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "bfea1c51dee68600e95cbf70f508ef64ed1938cee644cfff4093ab19e374ff85"
  end

  on_macos do
    url "https://github.com/chrisjenx/pooltime/releases/download/v1.79.0/pooltime-1.79.0-aarch64-apple-darwin.tar.gz"
    sha256 "eb0ca6acbc5b31f0aab2db936437d5a88bc675ab22372b6aa8ea832b013ea90d" # sha256 filled by release

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.79.0/pooltime-1.79.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "da28922aa4de77d2fd81f233a84332c1b643880d1884971e638c83739424c5ee" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.79.0/pooltime-1.79.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0d4b65b0de26a5eaff45919a521e399a5e2980ec962ee5ac25f833a76e66943d" # sha256 filled by release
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
