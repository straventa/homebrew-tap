class Tegas < Formula
  desc "Strict document format: check, export and verify"
  homepage "https://github.com/straventa/tegas"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/straventa/tegas/releases/download/v0.2.0/tegas-macos-arm64"
      sha256 "76367d6d7530dbf88eb19242df9b917436c38b03af0a4c7cd304c75b5a2a8098"
    end
    on_intel do
      url "https://github.com/straventa/tegas/releases/download/v0.2.0/tegas-macos-x86_64"
      sha256 "603fd49c0785e697865e43fa8d37aabc7231408be53ed9e9cf1e51945f196e8f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/straventa/tegas/releases/download/v0.2.0/tegas-linux-arm64"
      sha256 "a5f23ebb1f86b73acbb383fda2e05acaf9b57298927a18fa4b0446d0b02cc9cd"
    end
    on_intel do
      url "https://github.com/straventa/tegas/releases/download/v0.2.0/tegas-linux-x86_64"
      sha256 "691557805b9101d70078830dd9226d11e4be2d8188274b8b2422beaff85cbb7b"
    end
  end

  resource "notices" do
    url "https://github.com/straventa/tegas/releases/download/v0.2.0/THIRD-PARTY-NOTICES.txt"
    sha256 "825b4d9cc98fa4d8b767f446dd98af6e7cf15f91e523f289df469592302c2706"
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
