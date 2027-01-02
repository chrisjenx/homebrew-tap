# frozen_string_literal: true

# Homebrew formula for pooltime; the published copy lives in chrisjenx/homebrew-tap (Formula/pooltime.rb).
# Installs the prebuilt release binary (the version is read from the URLs). After a release, run
# `packaging/homebrew/update-formula.sh <version>` to fill in the URLs and sha256s.
class Pooltime < Formula
  desc "Pool Claude Max and ChatGPT/Codex accounts behind one local endpoint"
  homepage "https://github.com/chrisjenx/pooltime"
  license "MIT"

  bottle do
    root_url "https://github.com/chrisjenx/pooltime/releases/download/v1.96.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "2222e3d06706acfda3cb32890d23ca7f839c1d91881ed74d4015410478fee84e"
  end

  on_macos do
    url "https://github.com/chrisjenx/pooltime/releases/download/v1.96.0/pooltime-1.96.0-aarch64-apple-darwin.tar.gz"
    sha256 "412aa2fd72650c37630b79cbf74548b356f8268527412c9ecedb1a4b2dc97f58" # sha256 filled by release

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.96.0/pooltime-1.96.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a3a472a6eae46e4370864dd53457924b5e6c3bb9dd4fb0ece9c868cb9bf20113" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.96.0/pooltime-1.96.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1cff9275fd08888fa4ed2b3c4cd67546fabc43d4bd8d7b65abf8b7786d097052" # sha256 filled by release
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
