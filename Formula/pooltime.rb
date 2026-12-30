# frozen_string_literal: true

# Homebrew formula for pooltime; the published copy lives in chrisjenx/homebrew-tap (Formula/pooltime.rb).
# Installs the prebuilt release binary (the version is read from the URLs). After a release, run
# `packaging/homebrew/update-formula.sh <version>` to fill in the URLs and sha256s.
class Pooltime < Formula
  desc "Pool Claude Max and ChatGPT/Codex accounts behind one local endpoint"
  homepage "https://github.com/chrisjenx/pooltime"
  license "MIT"

  bottle do
    root_url "https://github.com/chrisjenx/pooltime/releases/download/v1.84.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "86b90d193d97bc74919cd1873591c1e178a35d6a68aa57f0b64f427f5092ecad"
  end

  on_macos do
    url "https://github.com/chrisjenx/pooltime/releases/download/v1.84.0/pooltime-1.84.0-aarch64-apple-darwin.tar.gz"
    sha256 "7e24bba557af3bc12c21a3114324f4d85305c2460ce63a13df0ced176b1b4053" # sha256 filled by release

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.84.0/pooltime-1.84.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6dbf09b3514699750b455ba5e7d90e5c3088fafd59d1ae141001ccdb76ac62f5" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.84.0/pooltime-1.84.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0b715f616924fe173b1e4d74d5acb2b29dcb4fc71420b7f2297dce61d5f29ebc" # sha256 filled by release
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
