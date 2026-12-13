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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.10.0/pooltime-1.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "f0fae76a8df6b89bcfe3fa9c8e530c85240c1ee1abab23ef0c79d7a6e9f7ec5a" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.10.0/pooltime-1.10.0-x86_64-apple-darwin.tar.gz"
      sha256 "3e5a2930fd1d024c9bc9f2d002febbe4c16c8c86bfa55c5ecf43a6ed2db397b4" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.10.0/pooltime-1.10.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1dafd9230d727f4d129992556067f79d291750dac50eda4e26475bea5c4888ca" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.10.0/pooltime-1.10.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5f6e8b71b00d70249c084f59be5f51826cac2800215d72c8ffca8f6e0a379011" # sha256 filled by release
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
