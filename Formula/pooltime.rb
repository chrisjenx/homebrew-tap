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
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.13.0/pooltime-1.13.0-aarch64-apple-darwin.tar.gz"
      sha256 "c2ef91079ce2ff38f11343a18a265deddc43afb9f863e1bc486b895e26273e65" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.13.0/pooltime-1.13.0-x86_64-apple-darwin.tar.gz"
      sha256 "e5a2d2de5e7cb0edb6ecb8ef8e8a2524adc009f9938a5b7677111f6210973ad8" # sha256 filled by release
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.13.0/pooltime-1.13.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "76952dd644327d628fe7cc7475d87ac3481c19fd8f257c086082acc7e9f85dfc" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.13.0/pooltime-1.13.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "460f7bac36bf98a6301fc1fba3ce211e98bdddedda2ed293b66450a27aa8148d" # sha256 filled by release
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
