class SkarnAT0380 < Formula
  desc "AI session security scanner with built-in session search"
  homepage "https://getskarn.com"
  version "0.38.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/skarn-security/skarn-dist/releases/download/v0.38.0/skarn-aarch64-macos.tar.gz"
      sha256 "a25f16db3f07d1bd16799a5921b3a33bad02c8d329938602bc6d078a9637c325"
    end
    on_intel do
      url "https://github.com/skarn-security/skarn-dist/releases/download/v0.38.0/skarn-x86_64-macos.tar.gz"
      sha256 "f287c07de9b0387546c1d908f7ebc23a3ee3f170bfc3b33774b3a6f1be91a436"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/skarn-security/skarn-dist/releases/download/v0.38.0/skarn-aarch64-linux.tar.gz"
      sha256 "8a44b192442719c7889d512f7747e6875b36e4a4746a68127f376575896f8eee"
    end
    on_intel do
      url "https://github.com/skarn-security/skarn-dist/releases/download/v0.38.0/skarn-x86_64-linux.tar.gz"
      sha256 "6d9cf90b130843ee84bcc4136fc0b005c587042639d8607b0439933fc8370cb5"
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
