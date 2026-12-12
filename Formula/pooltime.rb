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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.8.0/pooltime-1.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "a95f27c38af5a05c93972196ead375d31349d25f441aba6c113a35519a1c3ec6" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.8.0/pooltime-1.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "ae8faa968f19d9a8be270134cd24be3e3ec7d8f9a285c29b1dac4ae8a05df478" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.8.0/pooltime-1.8.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "eccd4e0f23a62725845c647f2dfe579ff897ddfe9f848a4b2b8022505fa29b78" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.8.0/pooltime-1.8.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "81e26f306607224bdf64ce8706f26f194ddef40f157e050ab832222169977f2c" # sha256 filled by release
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
