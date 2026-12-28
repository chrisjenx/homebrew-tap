# frozen_string_literal: true

# Homebrew formula for pooltime; the published copy lives in chrisjenx/homebrew-tap (Formula/pooltime.rb).
# Installs the prebuilt release binary (the version is read from the URLs). After a release, run
# `packaging/homebrew/update-formula.sh <version>` to fill in the URLs and sha256s.
class Pooltime < Formula
  desc "Pool Claude Max and ChatGPT/Codex accounts behind one local endpoint"
  homepage "https://github.com/chrisjenx/pooltime"
  license "MIT"

  bottle do
    root_url "https://github.com/chrisjenx/pooltime/releases/download/v1.76.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "3a8aa28f3ea55c464e7235ad237d8ed567e0628fe91e9cc89e19bb7871ed17c8"
  end

  on_macos do
    url "https://github.com/chrisjenx/pooltime/releases/download/v1.76.0/pooltime-1.76.0-aarch64-apple-darwin.tar.gz"
    sha256 "ba48a6bd9ee8bfb50b4371bddb84e3466146856a6145e7f1b2bb6d1759cd5712" # sha256 filled by release

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.76.0/pooltime-1.76.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e7c0a83c0b4abf7e62d18803a3c8da4c598c94f2be68482a536700ace3214b8e" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.76.0/pooltime-1.76.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a28f97afa408fbd5f218b410b8ec9efccb9dd2ff988540a2f72e7051ef50adce" # sha256 filled by release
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
