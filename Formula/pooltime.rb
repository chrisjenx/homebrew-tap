# frozen_string_literal: true

# Homebrew formula for pooltime; the published copy lives in chrisjenx/homebrew-tap (Formula/pooltime.rb).
# Installs the prebuilt release binary (the version is read from the URLs). After a release, run
# `packaging/homebrew/update-formula.sh <version>` to fill in the URLs and sha256s.
class Pooltime < Formula
  desc "Pool Claude Max and ChatGPT/Codex accounts behind one local endpoint"
  homepage "https://github.com/chrisjenx/pooltime"
  license "MIT"

  on_macos do
    url "https://github.com/chrisjenx/pooltime/releases/download/v1.50.0/pooltime-1.50.0-aarch64-apple-darwin.tar.gz"
    sha256 "6cb4987094abcbfc232f6a90cdc0d74a884779f8bc7d470617c9ec1654b2e5b5" # sha256 filled by release

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.50.0/pooltime-1.50.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "237f783a3e94569b497992dc21c5ad12c746cf8ce46dd7438fdd7737ac6775f4" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.50.0/pooltime-1.50.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "aeee774e7e0b8e14e27a33e662783e8650dc83c8594c9269a1ab39d6455f5832" # sha256 filled by release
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
