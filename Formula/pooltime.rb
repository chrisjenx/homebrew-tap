# frozen_string_literal: true

# Homebrew formula for pooltime; the published copy lives in chrisjenx/homebrew-tap (Formula/pooltime.rb).
# Installs the prebuilt release binary (the version is read from the URLs). After a release, run
# `packaging/homebrew/update-formula.sh <version>` to fill in the URLs and sha256s.
class Pooltime < Formula
  desc "Pool Claude Max and ChatGPT/Codex accounts behind one local endpoint"
  homepage "https://github.com/chrisjenx/pooltime"
  license "MIT"

  bottle do
    root_url "https://github.com/chrisjenx/pooltime/releases/download/v1.87.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "d1d82b33ba059b866c3605ae1d35747ff14cd0af83fead20270de3a2633aa052"
  end

  on_macos do
    url "https://github.com/chrisjenx/pooltime/releases/download/v1.87.0/pooltime-1.87.0-aarch64-apple-darwin.tar.gz"
    sha256 "6e7430c079f71e888a7c1a3a5d13ebbb5b8cf5d78d4cd9dbff844993fbe67234" # sha256 filled by release

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.87.0/pooltime-1.87.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7c9f49fd58b794fd6b9254f78115e93d191c7a831de7c72bc5a6117997eb22f7" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.87.0/pooltime-1.87.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "408b7ebbba6efe6c36c97cbb1012d7ccca1b37f543b731ec91748db8334fa912" # sha256 filled by release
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
