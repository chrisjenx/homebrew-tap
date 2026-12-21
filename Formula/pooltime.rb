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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.41.0/pooltime-1.41.0-aarch64-apple-darwin.tar.gz"
      sha256 "09516494403954a0bfd228e83e2be3d78223d9a8f0f2265bb9c34c2fb56714f9" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.41.0/pooltime-1.41.0-x86_64-apple-darwin.tar.gz"
      sha256 "3487280718ad23949567cb5d44df9960111686a9064b3a3653c304ab922abb25" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.41.0/pooltime-1.41.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "89c0c182388a324500fb6b3cbb0d0631395bd85f789647feccc7e2aa86e3b7dd" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.41.0/pooltime-1.41.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c31c78099cae61fd2b7f4daf50e4f8d27686f43c6d39b9accb07d604a2455dc7" # sha256 filled by release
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
