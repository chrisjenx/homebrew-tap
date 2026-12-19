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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.23.1/pooltime-1.23.1-aarch64-apple-darwin.tar.gz"
      sha256 "259ca8228ce575a0c9b66d84461ec28e9e275fa9b084bc66921d4601a57e574e" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.23.1/pooltime-1.23.1-x86_64-apple-darwin.tar.gz"
      sha256 "aa1827d793d5322ef8e72b0091b06f3a408f573db9869555ef7cd204029f641e" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.23.1/pooltime-1.23.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1bd34ec731c3033e0b7eaf78bdcc81d171a3a2cb5180346b293775510f50a27d" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.23.1/pooltime-1.23.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0649f58bcc34a2ec69452fbde665444f9c50a05d7f97808b9169df6aa9faf6bf" # sha256 filled by release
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
