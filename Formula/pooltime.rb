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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.17.0/pooltime-1.17.0-aarch64-apple-darwin.tar.gz"
      sha256 "b129421864edd17fa6de2a977b78c1fd1f34b2f2b1c73a3efefc97835a862107" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.17.0/pooltime-1.17.0-x86_64-apple-darwin.tar.gz"
      sha256 "c1f37b8045be518a257c8e198fcc567cf00cbed69270508d08fab193484fd546" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.17.0/pooltime-1.17.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "936f62bfeb3ee9d383b5fa1f88bf3208c18f7b152a913ed40cd8e869f4c3fab2" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.17.0/pooltime-1.17.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "898d276a52acc99c184b6c9e92acb58a1f649cbc87e6a722b51f883ef0364ee3" # sha256 filled by release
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
