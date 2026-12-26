# frozen_string_literal: true

# Homebrew formula for pooltime; the published copy lives in chrisjenx/homebrew-tap (Formula/pooltime.rb).
# Installs the prebuilt release binary (the version is read from the URLs). After a release, run
# `packaging/homebrew/update-formula.sh <version>` to fill in the URLs and sha256s.
class Pooltime < Formula
  desc "Pool Claude Max and ChatGPT/Codex accounts behind one local endpoint"
  homepage "https://github.com/chrisjenx/pooltime"
  license "MIT"

  bottle do
    root_url "https://github.com/chrisjenx/pooltime/releases/download/v1.72.0"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "d411a01b7f950442be8c0f360886bb082306c6230cfa9daaf5a6a555fa40eca4"
  end

  on_macos do
    url "https://github.com/chrisjenx/pooltime/releases/download/v1.72.0/pooltime-1.72.0-aarch64-apple-darwin.tar.gz"
    sha256 "6c8ec1869624595bc8a3b4b170ae20949907d19724bb612ac7342feab02f9d3d" # sha256 filled by release

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.72.0/pooltime-1.72.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d90753c9822834bda32f7e86f8778aa7d9916291c3623eb6269611f1f394e1b5" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.72.0/pooltime-1.72.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7d19b113da5a0397ace41673ad555eae2642f64ee1203b29372e61c2f170b963" # sha256 filled by release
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
