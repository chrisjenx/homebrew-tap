# frozen_string_literal: true

# Homebrew formula for pooltime; the published copy lives in chrisjenx/homebrew-tap (Formula/pooltime.rb).
# Installs the prebuilt release binary (the version is read from the URLs). After a release, run
# `packaging/homebrew/update-formula.sh <version>` to fill in the URLs and sha256s.
class Pooltime < Formula
  desc "Pool Claude Max and ChatGPT/Codex accounts behind one local endpoint"
  homepage "https://github.com/chrisjenx/pooltime"
  license "MIT"

  bottle do
    root_url "https://github.com/chrisjenx/pooltime/releases/download/v1.91.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "b2d4fa56491076c84b45003fb5793c7c2b657f3256faba5ced89364ec593e5dc"
  end

  on_macos do
    url "https://github.com/chrisjenx/pooltime/releases/download/v1.91.0/pooltime-1.91.0-aarch64-apple-darwin.tar.gz"
    sha256 "039f33d866f06ea1367179a3b8ad3070307d16abc304dd34061234e1d11309d2" # sha256 filled by release

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.91.0/pooltime-1.91.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "764c1a05f5878939999c917a0c1efa477e7a59f9bfaf220b70c28bcf2a5c0f77" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.91.0/pooltime-1.91.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "eaf2eb609198f52c780b1c47d8dd11986cf73c67c5a90a864ee5ab95bde6a942" # sha256 filled by release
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
