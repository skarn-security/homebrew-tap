class SkarnAT0390 < Formula
  desc "AI session security scanner with built-in session search"
  homepage "https://getskarn.com"
  version "0.39.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/skarn-security/skarn-dist/releases/download/v0.39.0/skarn-aarch64-macos.tar.gz"
      sha256 "97198b0a2af2d2657868c2e35eaebd8e7bb78e00be82ef775f3bf67e7592b646"
    end
    on_intel do
      url "https://github.com/skarn-security/skarn-dist/releases/download/v0.39.0/skarn-x86_64-macos.tar.gz"
      sha256 "a57c2f488fcd8f71e31e622bed3dcf69ed5d3340754a108ec23d661b54c35fa2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/skarn-security/skarn-dist/releases/download/v0.39.0/skarn-aarch64-linux.tar.gz"
      sha256 "c54f12914f4fbb85f6ae1587371026789b87283c0489eb925404a8cf41d2d7fb"
    end
    on_intel do
      url "https://github.com/skarn-security/skarn-dist/releases/download/v0.39.0/skarn-x86_64-linux.tar.gz"
      sha256 "8f381c80a03d487e670d38d0503834d35aa5b6d824c27c015b5c830d39cc1e9b"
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
