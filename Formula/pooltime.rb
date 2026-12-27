# frozen_string_literal: true

# Homebrew formula for pooltime; the published copy lives in chrisjenx/homebrew-tap (Formula/pooltime.rb).
# Installs the prebuilt release binary (the version is read from the URLs). After a release, run
# `packaging/homebrew/update-formula.sh <version>` to fill in the URLs and sha256s.
class Pooltime < Formula
  desc "Pool Claude Max and ChatGPT/Codex accounts behind one local endpoint"
  homepage "https://github.com/chrisjenx/pooltime"
  license "MIT"

  bottle do
    root_url "https://github.com/chrisjenx/pooltime/releases/download/v1.74.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "c2b7cae6f24d5157066db5483dc29e612ccff801cb1cb035fa2ec6bb8c31b532"
  end

  on_macos do
    url "https://github.com/chrisjenx/pooltime/releases/download/v1.74.0/pooltime-1.74.0-aarch64-apple-darwin.tar.gz"
    sha256 "6eb8231a1afe14437aa72884676652b11f4c41b195984659d20e4790a6043dc1" # sha256 filled by release

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.74.0/pooltime-1.74.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1c60d2b26588594635ae79af0662331cb3c3b0af5c9f95b36b2fdd6f3addae41" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.74.0/pooltime-1.74.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "17766db3f5b40f3e65070e1aea9216306d2c8e055b9d103e35fabf431eb52ed1" # sha256 filled by release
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
