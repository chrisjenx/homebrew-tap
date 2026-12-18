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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.18.0/pooltime-1.18.0-aarch64-apple-darwin.tar.gz"
      sha256 "52b1a24340c81c22a3bd8aa55e5ec69c33a2ecdbd3c9bf6034f446aa2718b062" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.18.0/pooltime-1.18.0-x86_64-apple-darwin.tar.gz"
      sha256 "02149d4e32db5f6733e5f11e34cd6233bed17d2f9553905f9369d8841941e23c" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.18.0/pooltime-1.18.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7bfc2a569c31f0eeb42a28687ab24e22ebba9ffb0425efe677af3fb6ad677d32" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.18.0/pooltime-1.18.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d95b99e2562c3d8eae600149cacb9ecf73e8369b1cfcefd49823c67a156fc993" # sha256 filled by release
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
