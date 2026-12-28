# frozen_string_literal: true

# Homebrew formula for pooltime; the published copy lives in chrisjenx/homebrew-tap (Formula/pooltime.rb).
# Installs the prebuilt release binary (the version is read from the URLs). After a release, run
# `packaging/homebrew/update-formula.sh <version>` to fill in the URLs and sha256s.
class Pooltime < Formula
  desc "Pool Claude Max and ChatGPT/Codex accounts behind one local endpoint"
  homepage "https://github.com/chrisjenx/pooltime"
  license "MIT"

  bottle do
    root_url "https://github.com/chrisjenx/pooltime/releases/download/v1.77.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "84374750087ec2eb77770878b746d6c05d33d5c751d7407ffa11afc67ba26659"
  end

  on_macos do
    url "https://github.com/chrisjenx/pooltime/releases/download/v1.77.0/pooltime-1.77.0-aarch64-apple-darwin.tar.gz"
    sha256 "dec7002dcb6395fcc8fe52591579c4281357f9e15406784311897568f17c40b3" # sha256 filled by release

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.77.0/pooltime-1.77.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5f1e87991775670c191544792e2141f27b32c7d3b77ba038eec538afbaa072af" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.77.0/pooltime-1.77.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b56823f6aaba88e168143a02d30cb38bdf1b490f02e120523cc1535be2d22ca7" # sha256 filled by release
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
