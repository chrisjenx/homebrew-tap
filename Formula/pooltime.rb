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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.37.1/pooltime-1.37.1-aarch64-apple-darwin.tar.gz"
      sha256 "bd64aaae6d75de9a7d36401ed8398a0774a694d5e8553ef03859211342657af0" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.37.1/pooltime-1.37.1-x86_64-apple-darwin.tar.gz"
      sha256 "77b50787c9018d5ea980f7837c29a553d73c34c27d241fe6071abe65a309ae1f" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.37.1/pooltime-1.37.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "24480cbf02947641233da733e492617f278902477e9960c53249b121d1a65f77" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.37.1/pooltime-1.37.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b610a89d976c19c5f947b337e53f11e867c1081e44cc3b0078b83e0f0b1a1f4f" # sha256 filled by release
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
