# frozen_string_literal: true

# Homebrew formula for pooltime; the published copy lives in chrisjenx/homebrew-tap (Formula/pooltime.rb).
# Installs the prebuilt release binary (the version is read from the URLs). After a release, run
# `packaging/homebrew/update-formula.sh <version>` to fill in the URLs and sha256s.
class Pooltime < Formula
  desc "Pool Claude Max and ChatGPT/Codex accounts behind one local endpoint"
  homepage "https://github.com/chrisjenx/pooltime"
  license "MIT"

  bottle do
    root_url "https://github.com/chrisjenx/pooltime/releases/download/v1.95.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "cacc99a6ee8dad333edaea8ad4123441410e869e2430d5f781cf82d5976f21fd"
  end

  on_macos do
    url "https://github.com/chrisjenx/pooltime/releases/download/v1.95.0/pooltime-1.95.0-aarch64-apple-darwin.tar.gz"
    sha256 "72e02824f80991e77c92de6e6e8f33ede3183727294e38ef819bde5d1b16147b" # sha256 filled by release

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.95.0/pooltime-1.95.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e80afb0f3e040d9b17d7e508f634caa91bfec4b7f6e5fa3b897bec6ab326e49f" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.95.0/pooltime-1.95.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9cfa5f6ef36328c75a829a99fdcb90721065339062b603bb0de774661f98e8ac" # sha256 filled by release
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
