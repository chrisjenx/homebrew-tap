# frozen_string_literal: true

# Homebrew formula for pooltime; the published copy lives in chrisjenx/homebrew-tap (Formula/pooltime.rb).
# Installs the prebuilt release binary (the version is read from the URLs). After a release, run
# `packaging/homebrew/update-formula.sh <version>` to fill in the URLs and sha256s.
class Pooltime < Formula
  desc "Pool Claude Max and ChatGPT/Codex accounts behind one local endpoint"
  homepage "https://github.com/chrisjenx/pooltime"
  license "MIT"

  bottle do
    root_url "https://github.com/chrisjenx/pooltime/releases/download/v1.81.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "cb5e37e3d6116796bbc9d03a7ec9d141b8ea74d9073f4c8aaf8587bd1875455c"
  end

  on_macos do
    url "https://github.com/chrisjenx/pooltime/releases/download/v1.81.0/pooltime-1.81.0-aarch64-apple-darwin.tar.gz"
    sha256 "fbc25a6d3fbc17cb18027657dad7f4478b6029768f46abc5bf5578cf54aefed6" # sha256 filled by release

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.81.0/pooltime-1.81.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6e2e1f983ba988036ec6c5ae1f6773e0dd4efce06384529a8679ea55429d6c00" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.81.0/pooltime-1.81.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "edef1b0955356720ed4f195288c78dc704cd1a91af104f157c6daf0092bbb40f" # sha256 filled by release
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
