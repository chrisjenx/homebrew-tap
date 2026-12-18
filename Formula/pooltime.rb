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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.16.0/pooltime-1.16.0-aarch64-apple-darwin.tar.gz"
      sha256 "53785b39c0567852ad2a0b1ead7937a9a21e237290fafec85974007f1e2b704d" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.16.0/pooltime-1.16.0-x86_64-apple-darwin.tar.gz"
      sha256 "0190a9c10718b960837f005af125763179122cdb9e5c018fa6766f8933576824" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.16.0/pooltime-1.16.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "01d8148f8c9892d4bba35cc67819be00f168c068a89567873b72024a08b97e47" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.16.0/pooltime-1.16.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3f40af25deb6c0266b2297e4329da6f635b7bba36f01b8e3cd8f74a5a0704f58" # sha256 filled by release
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
