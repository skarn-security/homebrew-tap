class SkarnAT110 < Formula
  desc "AI session security scanner with built-in session search"
  homepage "https://getskarn.com"
  version "1.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/skarn-security/skarn-dist/releases/download/v1.1.0/skarn-aarch64-macos.tar.gz"
      sha256 "a80d4f7119c245d8bfd00af83305313d8a65004e3d1d0e518df572f4f3078509"
    end
    on_intel do
      url "https://github.com/skarn-security/skarn-dist/releases/download/v1.1.0/skarn-x86_64-macos.tar.gz"
      sha256 "e9f8d5236411a21d9279ee1b5e303064d40c3cfde49b744a9918dc2555125823"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/skarn-security/skarn-dist/releases/download/v1.1.0/skarn-aarch64-linux.tar.gz"
      sha256 "08e0f384e0d4d3e948922adcaf7ac5a1c990e6f63cf8731d53137cca521d7eac"
    end
    on_intel do
      url "https://github.com/skarn-security/skarn-dist/releases/download/v1.1.0/skarn-x86_64-linux.tar.gz"
      sha256 "21844e77a719607301d4619fab22c490bef5612361bfdeea7bbcc561109c8b7f"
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
