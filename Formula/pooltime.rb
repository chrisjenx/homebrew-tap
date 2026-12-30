# frozen_string_literal: true

# Homebrew formula for pooltime; the published copy lives in chrisjenx/homebrew-tap (Formula/pooltime.rb).
# Installs the prebuilt release binary (the version is read from the URLs). After a release, run
# `packaging/homebrew/update-formula.sh <version>` to fill in the URLs and sha256s.
class Pooltime < Formula
  desc "Pool Claude Max and ChatGPT/Codex accounts behind one local endpoint"
  homepage "https://github.com/chrisjenx/pooltime"
  license "MIT"

  bottle do
    root_url "https://github.com/chrisjenx/pooltime/releases/download/v1.85.1"
    sha256 cellar: :any_skip_relocation, arm64_sonoma: "580b9ff3211717d7d19be29dfff99d0246508a7a7a1198cf89c25c26708deb4c"
  end

  on_macos do
    url "https://github.com/chrisjenx/pooltime/releases/download/v1.85.1/pooltime-1.85.1-aarch64-apple-darwin.tar.gz"
    sha256 "c216cdc7306ef3bd62fb5d28468eba8de732edc516675577d43a71a75d314176" # sha256 filled by release

    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.85.1/pooltime-1.85.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d5ac5de2a6497f182fedc5a39acd84928fa805c7cb67ee24762dff7e36c59cab" # sha256 filled by release
    end
    on_intel do
      url "https://github.com/chrisjenx/pooltime/releases/download/v1.85.1/pooltime-1.85.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "224d5953096fc74ec8065c45dd2bae199f6ceb277cbff0e59331a49083d6abe7" # sha256 filled by release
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
