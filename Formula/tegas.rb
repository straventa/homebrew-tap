class Tegas < Formula
  desc "Strict document format: check, export and verify"
  homepage "https://github.com/straventa/tegas"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/straventa/tegas/releases/download/v0.5.0/tegas-macos-arm64"
      sha256 "6ff9c5967c6e4056472ebf01239e89314c92b4512e0a39367858fe2d6d912583"
    end
    on_intel do
      url "https://github.com/straventa/tegas/releases/download/v0.5.0/tegas-macos-x86_64"
      sha256 "c2d3e82b9d927ef74a20a3e7234ff367b221c96a9fbcc3c117491eeba427d173"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/straventa/tegas/releases/download/v0.5.0/tegas-linux-arm64"
      sha256 "78836ebcba3c10feca7c9ce5c96de1eb5b1312d6b741d2ed383e72832e4290a2"
    end
    on_intel do
      url "https://github.com/straventa/tegas/releases/download/v0.5.0/tegas-linux-x86_64"
      sha256 "4b9e095cf8c85c3130207a6e9b4d41107d8aa97e32abe5d2de37787c143047a7"
    end
  end

  resource "notices" do
    url "https://github.com/straventa/tegas/releases/download/v0.5.0/THIRD-PARTY-NOTICES.txt"
    sha256 "85f71014ad7140eb462b86f8120e0bdbb116b133c22dd68034f811b317aa5079"
  end

  def install
    bin.install Dir["tegas-*"].first => "tegas"
    resource("notices").stage { prefix.install "THIRD-PARTY-NOTICES.txt" }
  end

  test do
    assert_match "tegas #{version}", shell_output("#{bin}/tegas --version")
    (testpath/"a.tegas").write "Hello.\n"
    assert_match "T1101", shell_output("#{bin}/tegas check #{testpath}/a.tegas", 1)
  end
end
