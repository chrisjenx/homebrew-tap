# frozen_string_literal: true

# Homebrew formula for pooltime; the published copy lives in chrisjenx/homebrew-tap (Formula/pooltime.rb).
# Installs the prebuilt release binary (the version is read from the URLs). After a release, run
# `packaging/homebrew/update-formula.sh <version>` to fill in the URLs and sha256s.
class Pooltime < Formula
  desc "Pool Claude Max and ChatGPT/Codex accounts behind one local endpoint"
  homepage "https://github.com/chrisjenx/pooltime"
  license "MIT"

  bottle do
    root_url "https://github.com/chrisjenx/pooltime/releases/download/v1.83.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "3a188d6178ebf09a3fd5a0a7f400acd72a2768df16708f214823823e73503db6"
  end

  on_macos do
    url "https://github.com/chrisjenx/pooltime/releases/download/v1.83.0/pooltime-1.83.0-aarch64-apple-darwin.tar.gz"
    sha256 "861e7117dd767494b1105f0fb3e82f5843a0de1d5d29e799c1cce5302ee04b49" # sha256 filled by release

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.83.0/pooltime-1.83.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cee7dde1414b0fc97ee8ae28df077f462cf1160c553e9211e493e011a703a8f6" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.83.0/pooltime-1.83.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2c59ddcadab0a9dac7005138bd1e8f02fa306f7448b7cae28eea98e95b65b9dc" # sha256 filled by release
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
