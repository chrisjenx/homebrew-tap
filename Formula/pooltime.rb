# frozen_string_literal: true

# Homebrew formula for pooltime; the published copy lives in chrisjenx/homebrew-tap (Formula/pooltime.rb).
# Installs the prebuilt release binary (the version is read from the URLs). After a release, run
# `packaging/homebrew/update-formula.sh <version>` to fill in the URLs and sha256s.
class Pooltime < Formula
  desc "Pool Claude Max and ChatGPT/Codex accounts behind one local endpoint"
  homepage "https://github.com/chrisjenx/pooltime"
  license "MIT"

  on_macos do
    url "https://github.com/chrisjenx/pooltime/releases/download/v1.59.0/pooltime-1.59.0-aarch64-apple-darwin.tar.gz"
    sha256 "834cd53e2f87a33f6a2aef9f71a47cd13f34f0db8d411741b17811c825c9d65e" # sha256 filled by release

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.59.0/pooltime-1.59.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "90678946ba29bb3973ce4837ff1fbf34148a2fd8cee409b61742a3e2dc89224a" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.59.0/pooltime-1.59.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8cc7a2459e1670e2f5eb4b4ee51d1dfcb52e8d8647338352aacb49af958bf6a8" # sha256 filled by release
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
