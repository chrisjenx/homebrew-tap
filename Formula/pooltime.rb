# frozen_string_literal: true

# Homebrew formula for pooltime; the published copy lives in chrisjenx/homebrew-tap (Formula/pooltime.rb).
# Installs the prebuilt release binary (the version is read from the URLs). After a release, run
# `packaging/homebrew/update-formula.sh <version>` to fill in the URLs and sha256s.
class Pooltime < Formula
  desc "Pool Claude Max and ChatGPT/Codex accounts behind one local endpoint"
  homepage "https://github.com/chrisjenx/pooltime"
  license "MIT"

  bottle do
    root_url "https://github.com/chrisjenx/pooltime/releases/download/v1.80.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "78d6d893828b455fcb3a4f57a1dce60e873be4898727761c02f3ef91191b2ac6"
  end

  on_macos do
    url "https://github.com/chrisjenx/pooltime/releases/download/v1.80.0/pooltime-1.80.0-aarch64-apple-darwin.tar.gz"
    sha256 "4ecdcb2d5283e437e88723437280c7f95a79a0d5601bc9f600e47ba0d3c078bb" # sha256 filled by release

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.80.0/pooltime-1.80.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0eaef97569af37d02e70ffe707a4acb0a8e257ab14d60c853eeea8fee3a5a9e2" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.80.0/pooltime-1.80.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4b19a785d461d5f38266f7ea01157e0b31b14503701da9c81282966d460a51b6" # sha256 filled by release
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
