# frozen_string_literal: true

# Homebrew formula for pooltime; the published copy lives in chrisjenx/homebrew-tap (Formula/pooltime.rb).
# Installs the prebuilt release binary (the version is read from the URLs). After a release, run
# `packaging/homebrew/update-formula.sh <version>` to fill in the URLs and sha256s.
class Pooltime < Formula
  desc "Pool Claude Max and ChatGPT/Codex accounts behind one local endpoint"
  homepage "https://github.com/chrisjenx/pooltime"
  license "MIT"

  bottle do
    root_url "https://github.com/chrisjenx/pooltime/releases/download/v1.73.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "5839696d28277dfaa429479bc20e8995955436ba033962ae47b530704b492d08"
  end

  on_macos do
    url "https://github.com/chrisjenx/pooltime/releases/download/v1.73.0/pooltime-1.73.0-aarch64-apple-darwin.tar.gz"
    sha256 "d66f586f98a2cf842648a9bda303be9d027456ac320b5ae47c343c678ea81c0c" # sha256 filled by release

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.73.0/pooltime-1.73.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "13f44d30d277ae6784b5b2d584b49139b3b73fad6d508b6fdbb5db8b09805ddf" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.73.0/pooltime-1.73.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d47aef4113c476f851c931826333d972adff3aa97f109f6a3bf92c63234a0dcf" # sha256 filled by release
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
