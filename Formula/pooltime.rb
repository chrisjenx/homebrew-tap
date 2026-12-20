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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.35.1/pooltime-1.35.1-aarch64-apple-darwin.tar.gz"
      sha256 "e2fe12528f3ad4aac71886d68edb1a624729fcf6a5ab1391dde0361155ceb089" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.35.1/pooltime-1.35.1-x86_64-apple-darwin.tar.gz"
      sha256 "9abd3d53654b62a58ed82afcc126e6faaf0537fc73e137ae302c648b5889a693" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.35.1/pooltime-1.35.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fed9a6595393ce32abe335267f997ab4de8d9c58835544e7b218df4985196852" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.35.1/pooltime-1.35.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b47ec6897e9de1ba9a4984307ab892a435bf559e711bbfdcb38d8a0d9d203f8a" # sha256 filled by release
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
