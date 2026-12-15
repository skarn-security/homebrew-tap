class SkarnAT101 < Formula
  desc "AI session security scanner with built-in session search"
  homepage "https://getskarn.com"
  version "1.0.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/skarn-security/skarn-dist/releases/download/v1.0.1/skarn-aarch64-macos.tar.gz"
      sha256 "6638994386f2b60d494f663f44866ace185b4eb1c2d337aa4faadd2f93c1fb58"
    end
    on_intel do
      url "https://github.com/skarn-security/skarn-dist/releases/download/v1.0.1/skarn-x86_64-macos.tar.gz"
      sha256 "7c4d088913d8fd935afe6afe3547e8a088220f5b0d772439ef11a10d027833ae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/skarn-security/skarn-dist/releases/download/v1.0.1/skarn-aarch64-linux.tar.gz"
      sha256 "350f28ea5c103b0f930fed0b52843a56c0c6846e4e4e5a6c5b39409269a2f1a5"
    end
    on_intel do
      url "https://github.com/skarn-security/skarn-dist/releases/download/v1.0.1/skarn-x86_64-linux.tar.gz"
      sha256 "6d58c36147a2ecff895c8c5d732aa4a35d0ae987729b6139e304edb2e4530fdb"
    end
  end

  def install
    bin.install "skarn"
    generate_completions_from_executable(bin/"skarn", "completion")
    man1.install Dir["skarn*.1"]
    doc.install "EULA.md", "THIRD-PARTY-NOTICES.md", "EDITIONS.md"
  end

  def caveats
    <<~EOS
      Get started:
        1. Scan this machine:                     skarn assess
        2. Get and install your free license:     skarn license ~/Downloads/<your>.skarnlicense
        3. Wire the AI-agent guard:               skarn setup
        4. Verify it's working:                   skarn doctor

      skarn assess needs no license. skarn check scans need one - get the free
      license at https://getskarn.com/free after a quick email confirmation.
      License status:  skarn license
      Manual:          man skarn

      Skarn is licensed under the Skarn End User License Agreement:
        installed at #{doc}/EULA.md and published at https://getskarn.com/terms/
      Skarn asks for your acceptance the first time you run it; running it
      constitutes acceptance.
    EOS
  end

  test do
    assert_match "skarn #{version}", shell_output("#{bin}/skarn --version")
  end
end
