# frozen_string_literal: true

# Homebrew formula for pooltime; the published copy lives in chrisjenx/homebrew-tap (Formula/pooltime.rb).
# Installs the prebuilt release binary (the version is read from the URLs). After a release, run
# `packaging/homebrew/update-formula.sh <version>` to fill in the URLs and sha256s.
class Pooltime < Formula
  desc "Pool Claude Max and ChatGPT/Codex accounts behind one local endpoint"
  homepage "https://github.com/chrisjenx/pooltime"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.34.0/pooltime-1.34.0-aarch64-apple-darwin.tar.gz"
      sha256 "4330253324ed483b8bdc7d120ea3e37d3f4a8fe7b0b67eb01a5529880e7ce5bc" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.34.0/pooltime-1.34.0-x86_64-apple-darwin.tar.gz"
      sha256 "7b0a634600809a2bb5dc626939b811dd5b94fe713e0efad489d496ba287d7386" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.34.0/pooltime-1.34.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7740113e5d8c11c2d28b58fd7ac051ef90fd3c0a0b099e6dbfed80e857b9bc46" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.34.0/pooltime-1.34.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "19cdb859804911c8dbe873f407d71b23f8156cacec5e2bdc29d01ebaf5febe21" # sha256 filled by release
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
