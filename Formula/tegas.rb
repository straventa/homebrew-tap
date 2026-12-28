class Tegas < Formula
  desc "Strict document format: check, export and verify"
  homepage "https://github.com/straventa/tegas"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/straventa/tegas/releases/download/v0.2.1/tegas-macos-arm64"
      sha256 "05d60872031ed581853a21905b9e3884b1fdb882afe0a3a2ebd5682beca1d684"
    end
    on_intel do
      url "https://github.com/straventa/tegas/releases/download/v0.2.1/tegas-macos-x86_64"
      sha256 "246c6b2933fe4919ffe1acea042f892d0b24510cf7dd20302520a5d0c353c80c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/straventa/tegas/releases/download/v0.2.1/tegas-linux-arm64"
      sha256 "0ff0133a1ab08a3b1996600f48683311043b6c00670a825730fe9f63121fc2a9"
    end
    on_intel do
      url "https://github.com/straventa/tegas/releases/download/v0.2.1/tegas-linux-x86_64"
      sha256 "b10e484e2567a82f54887d363a4b6c4a439d2b006eb931d3df71b4bc6cc9e0f2"
    end
  end

  resource "notices" do
    url "https://github.com/straventa/tegas/releases/download/v0.2.1/THIRD-PARTY-NOTICES.txt"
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
