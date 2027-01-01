# frozen_string_literal: true

# Homebrew formula for pooltime; the published copy lives in chrisjenx/homebrew-tap (Formula/pooltime.rb).
# Installs the prebuilt release binary (the version is read from the URLs). After a release, run
# `packaging/homebrew/update-formula.sh <version>` to fill in the URLs and sha256s.
class Pooltime < Formula
  desc "Pool Claude Max and ChatGPT/Codex accounts behind one local endpoint"
  homepage "https://github.com/chrisjenx/pooltime"
  license "MIT"

  bottle do
    root_url "https://github.com/chrisjenx/pooltime/releases/download/v1.92.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "296b23df0b69919f32485ae14bede142fc14add29d085668628ecb931e4f2acd"
  end

  on_macos do
    url "https://github.com/chrisjenx/pooltime/releases/download/v1.92.0/pooltime-1.92.0-aarch64-apple-darwin.tar.gz"
    sha256 "967a2771af9b7d75493709e0f23a8d54e7d909adc8dce8dced975055530ef4dd" # sha256 filled by release

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.92.0/pooltime-1.92.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0ffb74f895705c1ca36d41a7c0e0ede54f4e8d7dadb2a414e91095002b8447ff" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.92.0/pooltime-1.92.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fe939d122355a0977a579f0a868b7fdc618f06d4a184d68fdfd650929cfc9f15" # sha256 filled by release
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
