# frozen_string_literal: true

# Homebrew formula for pooltime; the published copy lives in chrisjenx/homebrew-tap (Formula/pooltime.rb).
# Installs the prebuilt release binary (the version is read from the URLs). After a release, run
# `packaging/homebrew/update-formula.sh <version>` to fill in the URLs and sha256s.
class Pooltime < Formula
  desc "Pool Claude Max and ChatGPT/Codex accounts behind one local endpoint"
  homepage "https://github.com/chrisjenx/pooltime"
  license "MIT"

  bottle do
    root_url "https://github.com/chrisjenx/pooltime/releases/download/v1.78.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "9849518b82e8fae8e8dd42be364e17d6543b021d5cee7ab7173a6ebd99776421"
  end

  on_macos do
    url "https://github.com/chrisjenx/pooltime/releases/download/v1.78.0/pooltime-1.78.0-aarch64-apple-darwin.tar.gz"
    sha256 "4c6b4df4d29f2ad56be2bbe257d00579603c34dc91705cd30cde515e30a5aaec" # sha256 filled by release

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.78.0/pooltime-1.78.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f2e267d9962a83b360c5199545377e448c0f2d948d6614c39e3b8db10b7d1dc3" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.78.0/pooltime-1.78.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "01e3310e12fc4b73def0127f2b9a8ff9e3c31d8accc66b5083719a7a460eeae1" # sha256 filled by release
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
