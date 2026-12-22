class SkarnCollectAT110 < Formula
  desc "Receive fleet drops from enrolled machines"
  homepage "https://getskarn.com"
  version "1.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/skarn-security/skarn-dist/releases/download/v1.1.0/skarn-collect-aarch64-macos.tar.gz"
      sha256 "a24870155feaeb2d21e7676ba05d1aaaf9648ee7b436bbdfd124b6f5040e78c4"
    end
    on_intel do
      url "https://github.com/skarn-security/skarn-dist/releases/download/v1.1.0/skarn-collect-x86_64-macos.tar.gz"
      sha256 "99d0f4e35c83fb137032d28aa28aa53cccd81730a0d1180fcee70559859f651f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/skarn-security/skarn-dist/releases/download/v1.1.0/skarn-collect-aarch64-linux.tar.gz"
      sha256 "cca0fc730c681f0033bea21572f94f9fc1ea24f10f659a397afb30b04a5cab02"
    end
    on_intel do
      url "https://github.com/skarn-security/skarn-dist/releases/download/v1.1.0/skarn-collect-x86_64-linux.tar.gz"
      sha256 "d264a140ce537fb98a57bbc4d5be3ecab2b22e493be821b76ec7af838d2f5a30"
    end
  end

  def install
    bin.install "skarn-collect"
    man1.install "skarn-collect.1", *Dir["skarn-collect-*.1"]
    doc.install "EULA.md", "THIRD-PARTY-NOTICES.md", "EDITIONS.md"
  end

  def caveats
    <<~EOS
      Start with skarn-collect init --spool /absolute/path --org NAME.
      The collector requires an Enterprise license.
      Manual: man skarn-collect

      Skarn is licensed under the Skarn End User License Agreement:
        installed at #{doc}/EULA.md and published at https://getskarn.com/terms/
    EOS
  end

  test do
    assert_equal "skarn-collect #{version}\n", shell_output("#{bin}/skarn-collect --version")
  end
end
