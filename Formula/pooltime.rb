# frozen_string_literal: true

# Homebrew formula for pooltime; the published copy lives in chrisjenx/homebrew-tap (Formula/pooltime.rb).
# Installs the prebuilt release binary (the version is read from the URLs). After a release, run
# `packaging/homebrew/update-formula.sh <version>` to fill in the URLs and sha256s.
class Pooltime < Formula
  desc "Pool Claude Max and ChatGPT/Codex accounts behind one local endpoint"
  homepage "https://github.com/chrisjenx/pooltime"
  license "MIT"

  bottle do
    root_url "https://github.com/chrisjenx/pooltime/releases/download/v1.81.1"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "6d84e8837ac91ed75313b0fcd499d52a96e530de46ba3e927e7671c62f9e5fc9"
  end

  on_macos do
    url "https://github.com/chrisjenx/pooltime/releases/download/v1.81.1/pooltime-1.81.1-aarch64-apple-darwin.tar.gz"
    sha256 "e327c7a718dabfecc835453e8e1603592de0962f290774f9da17369275ec5648" # sha256 filled by release

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.81.1/pooltime-1.81.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fe43d687059482ee84f271cf74e1654d8ad2fcca2ec41094906f5e71439aac83" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.81.1/pooltime-1.81.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6a6de59916a6cbeb5d9580c1b975d03b8a5032b8da701d0d63b413c9bd212cde" # sha256 filled by release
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
