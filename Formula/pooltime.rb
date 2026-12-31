# frozen_string_literal: true

# Homebrew formula for pooltime; the published copy lives in chrisjenx/homebrew-tap (Formula/pooltime.rb).
# Installs the prebuilt release binary (the version is read from the URLs). After a release, run
# `packaging/homebrew/update-formula.sh <version>` to fill in the URLs and sha256s.
class Pooltime < Formula
  desc "Pool Claude Max and ChatGPT/Codex accounts behind one local endpoint"
  homepage "https://github.com/chrisjenx/pooltime"
  license "MIT"

  bottle do
    root_url "https://github.com/chrisjenx/pooltime/releases/download/v1.88.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "cdbc630622bd2c214cef9513d8ef3c18ec1e3f63095cc06a0594b9d02d9b3ec1"
  end

  on_macos do
    url "https://github.com/chrisjenx/pooltime/releases/download/v1.88.0/pooltime-1.88.0-aarch64-apple-darwin.tar.gz"
    sha256 "4fb9d9919ec51c5a6e446bc7d69cc3141862d5c5743f5e7a2ad3410d32df1e01" # sha256 filled by release

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.88.0/pooltime-1.88.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "67c9a64343e52d833d6012bc90bd262283c730fa9a3be582f252aa73db572ff9" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.88.0/pooltime-1.88.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d9c553edb20ae31eecea818b8db1ba1a94999f2e5551fbf4db1b3ba3216afae7" # sha256 filled by release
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
