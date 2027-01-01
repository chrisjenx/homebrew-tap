# frozen_string_literal: true

# Homebrew formula for pooltime; the published copy lives in chrisjenx/homebrew-tap (Formula/pooltime.rb).
# Installs the prebuilt release binary (the version is read from the URLs). After a release, run
# `packaging/homebrew/update-formula.sh <version>` to fill in the URLs and sha256s.
class Pooltime < Formula
  desc "Pool Claude Max and ChatGPT/Codex accounts behind one local endpoint"
  homepage "https://github.com/chrisjenx/pooltime"
  license "MIT"

  bottle do
    root_url "https://github.com/chrisjenx/pooltime/releases/download/v1.94.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "7f4642b6f750178b3a40e92cfd9fb4e8062dfc546b7e67c3ee9c114021214d22"
  end

  on_macos do
    url "https://github.com/chrisjenx/pooltime/releases/download/v1.94.0/pooltime-1.94.0-aarch64-apple-darwin.tar.gz"
    sha256 "a7c19ecb68985f0a7706cd0d0e095339c4c0cab98c62e1f2f220bec3bd7d895f" # sha256 filled by release

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.94.0/pooltime-1.94.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "390a83c9c6df4a4998e029b87219a81a5243da1eb2b8cc44e9ffd4a52204dccd" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.94.0/pooltime-1.94.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bbd3afcce6e92ec2d8970d6974be6151fe50e16cf09dc81b6d7d52fdcf55a394" # sha256 filled by release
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
