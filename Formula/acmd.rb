class Acmd < Formula
  desc "Run AI coding agents and terminals as sessions you reach from any machine"
  homepage "https://github.com/brettmostert/homebrew-tap"
  version "0.136.0"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :tahoe

    on_arm do
      url "https://github.com/brettmostert/homebrew-tap/releases/download/agent-command-v#{version}/acmd-#{version}-darwin-arm64.tar.gz"
      sha256 "c60897087d23afd6ecf0529bf8af24fae0931ed69a102f4bbe8337361421a9b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/brettmostert/homebrew-tap/releases/download/agent-command-v#{version}/acmd-#{version}-linux-arm64.tar.gz"
      sha256 "f9020bb26072105a3ed2a604dc731e04450d69af5de83416aba2da5d6e38e8c7"
    end
    on_intel do
      url "https://github.com/brettmostert/homebrew-tap/releases/download/agent-command-v#{version}/acmd-#{version}-linux-amd64.tar.gz"
      sha256 "efa1c25dccda8238fd71fc7e1c193e2f71176de8450947856f496f8968f83df3"
    end
  end

  # Upgrading from the app's cask from before it used this formula: the old
  # cask linked these to the acmd inside the app.
  link_overwrite "bin/acmd", "bin/agent-command"

  def install
    bin.install "bin/acmd", "bin/agent-command"
    # The speech engine, which acmd finds in ../libexec.
    libexec.install "libexec/acmd-speech"
  end

  # No acmd init here: Homebrew runs install steps with HOME set to a
  # throwaway folder, so it would set up nothing, and it would stop the
  # service you have. acmd sets itself up the first time it runs.

  def caveats
    <<~EOS
      acmd sets itself up the first time it runs: it adds the Claude Code hooks,
      saves your login shell's environment and installs the service that runs
      acmd's daemon, from boot on Linux and WSL2 and from login on macOS. Run
      any acmd command, or open the app, to start it. `acmd init` does the same
      by hand, and is safe to run again. WSL2 needs systemd turned on for the
      service ([boot] systemd=true in /etc/wsl.conf).

      Upgrades need nothing more: within a minute the daemon restarts on the
      new version by itself, and sessions keep running.

      Before `brew uninstall acmd`, run `acmd uninstall`: it ends sessions,
      removes the service and the hooks.
    EOS
  end

  test do
    assert_match "agent-command #{version}", shell_output("#{bin}/acmd version")
  end
end
