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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.12.0/pooltime-1.12.0-aarch64-apple-darwin.tar.gz"
      sha256 "60aa07be198bc167471bf32d73c5032c9eea57578c3b45e923c1e0ad78719f63" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.12.0/pooltime-1.12.0-x86_64-apple-darwin.tar.gz"
      sha256 "f370361c3693acfc77d6775e576bd9ebaf71acb82517a94f2092a575cc251059" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.12.0/pooltime-1.12.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f43599f200d54541a87fc1e54a81c3b6c3de505c406817158a196a44900914ff" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.12.0/pooltime-1.12.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "31e85a5b08d2979687a60138fc2dff2c86459019b8e5cac813a4f088640f5d01" # sha256 filled by release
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
