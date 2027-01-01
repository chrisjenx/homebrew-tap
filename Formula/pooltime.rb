# frozen_string_literal: true

# Homebrew formula for pooltime; the published copy lives in chrisjenx/homebrew-tap (Formula/pooltime.rb).
# Installs the prebuilt release binary (the version is read from the URLs). After a release, run
# `packaging/homebrew/update-formula.sh <version>` to fill in the URLs and sha256s.
class Pooltime < Formula
  desc "Pool Claude Max and ChatGPT/Codex accounts behind one local endpoint"
  homepage "https://github.com/chrisjenx/pooltime"
  license "MIT"

  bottle do
    root_url "https://github.com/chrisjenx/pooltime/releases/download/v1.90.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "829c351ab700e0febeebb3db61a4eb8948302278d4783affe866205aefbfb59b"
  end

  on_macos do
    url "https://github.com/chrisjenx/pooltime/releases/download/v1.90.0/pooltime-1.90.0-aarch64-apple-darwin.tar.gz"
    sha256 "6564eb21c5157afc3b40ba3f2d1f7dbfc5cd8c61666c2a8e7016b1a384c9f2fa" # sha256 filled by release

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.90.0/pooltime-1.90.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ae598271bc58bd10c3bc5c4edf61e9163baea116d38694d5d33488980b4087e4" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.90.0/pooltime-1.90.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e5bd776a48e5eafd8a2763d958fae50b07ed975b62f349e211017723c49cbdfc" # sha256 filled by release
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
