class SkarnSend < Formula
  desc "Send fleet drops to your collector"
  homepage "https://getskarn.com"
  version "1.1.0"
  license :cannot_represent

  depends_on "skarn-security/tap/skarn"

  on_macos do
    on_arm do
      url "https://github.com/skarn-security/skarn-dist/releases/download/v1.1.0/skarn-send-aarch64-macos.tar.gz"
      sha256 "03b71556680091a78e44bbf68c12329cfee1af2b43b70903b1d554f3f7b85b2d"
    end
    on_intel do
      url "https://github.com/skarn-security/skarn-dist/releases/download/v1.1.0/skarn-send-x86_64-macos.tar.gz"
      sha256 "267a6855d7ed7a105cdbc8dffedf3756e50e8a45e01d1c9c5ea169b808411066"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/skarn-security/skarn-dist/releases/download/v1.1.0/skarn-send-aarch64-linux.tar.gz"
      sha256 "254169014d50400d752681a94d5cc5d98618a398b4b3aa040af6b9d44ca99413"
    end
    on_intel do
      url "https://github.com/skarn-security/skarn-dist/releases/download/v1.1.0/skarn-send-x86_64-linux.tar.gz"
      sha256 "d3ddd872a81d1ff07cc06f0ae3ea937b9d9d8aebbc1d56352a511d684f73127b"
    end
  end

  def install
    bin.install "skarn-send"
    man1.install "skarn-send.1", *Dir["skarn-send-*.1"]
    doc.install "EULA.md", "THIRD-PARTY-NOTICES.md", "EDITIONS.md"
  end

  service do
    run [opt_bin/"skarn-send", "run"]
    run_type :cron
    cron "0 0 * * *"
    environment_variables PATH: std_service_path_env
    process_type :background
    log_path var/"log/skarn-send.log"
    error_log_path var/"log/skarn-send.log"
  end

  def caveats
    <<~EOS
      Run skarn-send join --collector URL and paste the invite at the prompt.
      When enrolment completes, join registers the daily schedule through brew services.
      Manual: man skarn-send

      Skarn is licensed under the Skarn End User License Agreement:
        installed at #{doc}/EULA.md and published at https://getskarn.com/terms/
    EOS
  end

  test do
    assert_equal "skarn-send #{version}\n", shell_output("#{bin}/skarn-send --version")
  end
end
