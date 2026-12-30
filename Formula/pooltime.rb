# frozen_string_literal: true

# Homebrew formula for pooltime; the published copy lives in chrisjenx/homebrew-tap (Formula/pooltime.rb).
# Installs the prebuilt release binary (the version is read from the URLs). After a release, run
# `packaging/homebrew/update-formula.sh <version>` to fill in the URLs and sha256s.
class Pooltime < Formula
  desc "Pool Claude Max and ChatGPT/Codex accounts behind one local endpoint"
  homepage "https://github.com/chrisjenx/pooltime"
  license "MIT"

  bottle do
    root_url "https://github.com/chrisjenx/pooltime/releases/download/v1.82.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "d5d783e72146a90f8f7d80d25ad09ad5b6cdb679c3e31632230a27a92b1ae5e3"
  end

  on_macos do
    url "https://github.com/chrisjenx/pooltime/releases/download/v1.82.0/pooltime-1.82.0-aarch64-apple-darwin.tar.gz"
    sha256 "56e7c32af477dc8c96615a206e963040360ba51cf335e1ac511a2268b4c8f39c" # sha256 filled by release

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.82.0/pooltime-1.82.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e396d44d836f252b423f1b46f40bec78c1b316138d715e69301fccb320df9b0a" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.82.0/pooltime-1.82.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0cb587bda6f001f8a132cbcc1005faf8829b4bbe9d0d07a03a1eb5380a9992ff" # sha256 filled by release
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
