# frozen_string_literal: true

# Homebrew formula for pooltime; the published copy lives in chrisjenx/homebrew-tap (Formula/pooltime.rb).
# Installs the prebuilt release binary (the version is read from the URLs). After a release, run
# `packaging/homebrew/update-formula.sh <version>` to fill in the URLs and sha256s.
class Pooltime < Formula
  desc "Pool Claude Max and ChatGPT/Codex accounts behind one local endpoint"
  homepage "https://github.com/chrisjenx/pooltime"
  license "MIT"

  bottle do
    root_url "https://github.com/chrisjenx/pooltime/releases/download/v1.75.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "168a94417f997e3d31a0f6fbb593d599565ff1ba2e2632c8a7ce45f747b5d05d"
  end

  on_macos do
    url "https://github.com/chrisjenx/pooltime/releases/download/v1.75.0/pooltime-1.75.0-aarch64-apple-darwin.tar.gz"
    sha256 "91a04506e69365d4e1af8c39227f38583f21783d1a2df994727736a8bb404832" # sha256 filled by release

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.75.0/pooltime-1.75.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "163de430f5640fd30ca311bf1b489ef4e03bee14e62f994c1e2e73442705b9b3" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.75.0/pooltime-1.75.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5079085c9c61453f537755909a47fbf29ef01f67477204416133aa443e357ecf" # sha256 filled by release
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
