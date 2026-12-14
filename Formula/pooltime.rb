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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.11.0/pooltime-1.11.0-aarch64-apple-darwin.tar.gz"
      sha256 "a7bdca79222804e163c6a3f2e754a5bba16d2af66473e2931ded9863f45b6577" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.11.0/pooltime-1.11.0-x86_64-apple-darwin.tar.gz"
      sha256 "1ccf922967254b5dfd6c3950651b3d514fbdc436b9cfe5a2afe93d0560f6b6d7" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.11.0/pooltime-1.11.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6e9fa8c6fe4a1e866867d84589928b43606228aa381614e8f536ba7c26ab344f" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.11.0/pooltime-1.11.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e1b400e5916ae67ac2a04a0f52930ebc3be867191bcd1bbb2272ff1d0d17ed55" # sha256 filled by release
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
