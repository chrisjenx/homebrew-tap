# frozen_string_literal: true

# Homebrew formula for pooltime; the published copy lives in chrisjenx/homebrew-tap (Formula/pooltime.rb).
# Installs the prebuilt release binary (the version is read from the URLs). After a release, run
# `packaging/homebrew/update-formula.sh <version>` to fill in the URLs and sha256s.
class Pooltime < Formula
  desc "Pool Claude Max and ChatGPT/Codex accounts behind one local endpoint"
  homepage "https://github.com/chrisjenx/pooltime"
  license "MIT"

  bottle do
    root_url "https://github.com/chrisjenx/pooltime/releases/download/v1.85.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "cc5e8b34b159e893a275e0a467ebe53b4608839128d5d96407f297fa37325122"
  end

  on_macos do
    url "https://github.com/chrisjenx/pooltime/releases/download/v1.85.0/pooltime-1.85.0-aarch64-apple-darwin.tar.gz"
    sha256 "6046b25756c2f8fc37ed52004f52241cfeb7d2e04e5978abb966ca61866fa215" # sha256 filled by release

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.85.0/pooltime-1.85.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "57f6d652f1dfe3527a9342f77ce82b91b2aa54d38cf4aacb77476ae1e7316e89" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.85.0/pooltime-1.85.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6cea7bb688e18b39a88676ea2d5fdbe88e1f04103f2f9d907c45f2dbcfd70be4" # sha256 filled by release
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
