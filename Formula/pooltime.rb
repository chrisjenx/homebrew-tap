# frozen_string_literal: true

# Homebrew formula for pooltime; the published copy lives in chrisjenx/homebrew-tap (Formula/pooltime.rb).
# Installs the prebuilt release binary (the version is read from the URLs). After a release, run
# `packaging/homebrew/update-formula.sh <version>` to fill in the URLs and sha256s.
class Pooltime < Formula
  desc "Pool Claude Max and ChatGPT/Codex accounts behind one local endpoint"
  homepage "https://github.com/chrisjenx/pooltime"
  license "MIT"

  bottle do
    root_url "https://github.com/chrisjenx/pooltime/releases/download/v1.93.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "ead913477e9a2ae51acb01288750462f814f93d0e591802b86bacf3b00777de3"
  end

  on_macos do
    url "https://github.com/chrisjenx/pooltime/releases/download/v1.93.0/pooltime-1.93.0-aarch64-apple-darwin.tar.gz"
    sha256 "cdb2da3273e8b3ece1e4d6038ad1d7b99a20d5ef137a4b2b58af413204ce199f" # sha256 filled by release

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.93.0/pooltime-1.93.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2861be21255ffba284469efc89040669b7deba024c1cf104367c7f9143695813" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.93.0/pooltime-1.93.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "20692868b4d73eba1e6528c66d4be18711dee2250d83eed7f318b463d2d833b8" # sha256 filled by release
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
