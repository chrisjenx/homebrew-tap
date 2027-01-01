# frozen_string_literal: true

# Homebrew formula for pooltime; the published copy lives in chrisjenx/homebrew-tap (Formula/pooltime.rb).
# Installs the prebuilt release binary (the version is read from the URLs). After a release, run
# `packaging/homebrew/update-formula.sh <version>` to fill in the URLs and sha256s.
class Pooltime < Formula
  desc "Pool Claude Max and ChatGPT/Codex accounts behind one local endpoint"
  homepage "https://github.com/chrisjenx/pooltime"
  license "MIT"

  bottle do
    root_url "https://github.com/chrisjenx/pooltime/releases/download/v1.89.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "cfac4814751c692edfc9f219f295dcd2e1d6e0779f34813268a75f33a2fc1224"
  end

  on_macos do
    url "https://github.com/chrisjenx/pooltime/releases/download/v1.89.0/pooltime-1.89.0-aarch64-apple-darwin.tar.gz"
    sha256 "e1beb80318de83c15999097dff3c515d1071a1fdf9c7ebc1573a2f797b3a95a0" # sha256 filled by release

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.89.0/pooltime-1.89.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c1291595badefc353e99e568033b0c4c1ae945eeadc5d4a423ad1a696aaa89cb" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.89.0/pooltime-1.89.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "41badc8a6ea6465443b99e10764dfaa16bd2c1c8c24dbb9eaf37288c61d601c9" # sha256 filled by release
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
