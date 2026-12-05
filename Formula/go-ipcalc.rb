class GoIpcalc < Formula
  desc "Go port of ipcalc: IPv4/IPv6 network calculator"
  homepage "https://gitlab.com/ipcalc/go-ipcalc"
  license "GPL-2.0-only"

  on_macos do
    on_arm do
      url "https://gitlab.com/api/v4/projects/ipcalc%2Fgo-ipcalc/packages/generic/ipcalc/1.2.1/ipcalc_1.2.1_darwin_arm64.tar.gz"
      sha256 "dfae4f12584aed03f9d02f5c50f7a7c52ccb39f45ed81571e395162f5814e499"
    end
    on_intel do
      url "https://gitlab.com/api/v4/projects/ipcalc%2Fgo-ipcalc/packages/generic/ipcalc/1.2.1/ipcalc_1.2.1_darwin_amd64.tar.gz"
      sha256 "6dc2ad6a22990c2947691e167bebb8214a67ab95b30db06c02db2ff54de490eb"
    end
  end
  on_linux do
    on_arm do
      url "https://gitlab.com/api/v4/projects/ipcalc%2Fgo-ipcalc/packages/generic/ipcalc/1.2.1/ipcalc_1.2.1_linux_arm64.tar.gz"
      sha256 "734905c054cb2a423b25305717c904c50a35b0c9fdf6bea574fea6926704c4f4"
    end
    on_intel do
      url "https://gitlab.com/api/v4/projects/ipcalc%2Fgo-ipcalc/packages/generic/ipcalc/1.2.1/ipcalc_1.2.1_linux_amd64.tar.gz"
      sha256 "1a47c97eaf4098a085fce8131b0757036144032b33d02d776b7e27cd64b2b97e"
    end
  end

  conflicts_with "ipcalc", because: "both install an `ipcalc` binary"

  def install
    bin.install "ipcalc"
    man1.install "ipcalc.1"
  end

  test do
    assert_match "Network:\t192.168.1.0/24", shell_output("#{bin}/ipcalc 192.168.1.10/24")
    assert_match version.to_s, shell_output("#{bin}/ipcalc -v")
  end
end
