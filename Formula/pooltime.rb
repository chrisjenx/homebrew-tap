# frozen_string_literal: true

# Homebrew formula for pooltime; the published copy lives in chrisjenx/homebrew-tap (Formula/pooltime.rb).
# Installs the prebuilt release binary (the version is read from the URLs). After a release, run
# `packaging/homebrew/update-formula.sh <version>` to fill in the URLs and sha256s.
class Pooltime < Formula
  desc "Pool Claude Max and ChatGPT/Codex accounts behind one local endpoint"
  homepage "https://github.com/chrisjenx/pooltime"
  license "MIT"

  bottle do
    root_url "https://github.com/chrisjenx/pooltime/releases/download/v1.71.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "cf78a3765c57e43bcddfd866464341e3acf93a215399a96f755a972c39d22af4"
  end

  on_macos do
    url "https://github.com/chrisjenx/pooltime/releases/download/v1.71.0/pooltime-1.71.0-aarch64-apple-darwin.tar.gz"
    sha256 "beb711f89609ca79e7ed3aff23b56d1c3a8208b2300a62b2cc9e8dd339c7a7b4" # sha256 filled by release

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.71.0/pooltime-1.71.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "892792bade4cf0e978194aa347162d16fd2e53b7c1a03a9ec32f93d945b5ab57" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.71.0/pooltime-1.71.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e01ca61e82e55ebed78ca913fc13e8fe870b16f85dac18302a57fee932dcb111" # sha256 filled by release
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
