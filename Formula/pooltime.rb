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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.37.0/pooltime-1.37.0-aarch64-apple-darwin.tar.gz"
      sha256 "aba8d50c16a5cc0579b0b755868e5712fff8235d8c923cc5de86d17ea3afa7ab" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.37.0/pooltime-1.37.0-x86_64-apple-darwin.tar.gz"
      sha256 "29febe75407b6ade50b3b0629fc6d79f4b4ba75d05afb9ff8f15acfcc0a695fb" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.37.0/pooltime-1.37.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2c83a1b59a08da174411bb3a8956634ef8b66c8a7c0e3bcd57b44a05f788155d" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.37.0/pooltime-1.37.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "51283c62239c5827724d6a08c4ff0d0d1047b851c70a2f2a9f29d361a72200a5" # sha256 filled by release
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
