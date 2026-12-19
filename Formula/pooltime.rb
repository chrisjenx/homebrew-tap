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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.22.0/pooltime-1.22.0-aarch64-apple-darwin.tar.gz"
      sha256 "90ea164ef9de67dbf6de3be9002251b6f5511b2fecdf1117529921ad49c8a11e" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.22.0/pooltime-1.22.0-x86_64-apple-darwin.tar.gz"
      sha256 "62c2deac49d30563cad0e5f1a263703dc5c1aeae8de5b8f68225fbf48d331706" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.22.0/pooltime-1.22.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6bd36688635f064b843fa217cd4e52ceeff64bf1b80adc784c68da54ab79c43c" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.22.0/pooltime-1.22.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0d0def6134e9521ff33ec8cb8b97109d7dc8be807fe2ed7d4da4774f09824ef0" # sha256 filled by release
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
