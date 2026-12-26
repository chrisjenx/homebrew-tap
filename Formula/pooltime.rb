# frozen_string_literal: true

# Homebrew formula for pooltime; the published copy lives in chrisjenx/homebrew-tap (Formula/pooltime.rb).
# Installs the prebuilt release binary (the version is read from the URLs). After a release, run
# `packaging/homebrew/update-formula.sh <version>` to fill in the URLs and sha256s.
class Pooltime < Formula
  desc "Pool Claude Max and ChatGPT/Codex accounts behind one local endpoint"
  homepage "https://github.com/chrisjenx/pooltime"
  license "MIT"

  bottle do
    root_url "https://github.com/chrisjenx/pooltime/releases/download/v1.70.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "0c07d0216034dbb11e0a67f7c2f1735a41456aa6256739bee317fc63c383b5ac"
  end

  on_macos do
    url "https://github.com/chrisjenx/pooltime/releases/download/v1.70.0/pooltime-1.70.0-aarch64-apple-darwin.tar.gz"
    sha256 "3d3af4696a5662ea8e03737eb6ca3eed9d02bf40d1d6c37dcc095ea3042f087d" # sha256 filled by release

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.70.0/pooltime-1.70.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f8ff9373a4c7c63bee97d105b3767807bcb583ea63c14a5767eef9171cc0a829" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.70.0/pooltime-1.70.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b0c2c35f07294aac9477c9e38b130e95ed88cfcba6b33536a9f99227a1f02e9f" # sha256 filled by release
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
