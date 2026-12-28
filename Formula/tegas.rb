class Tegas < Formula
  desc "Strict document format: check, export and verify"
  homepage "https://github.com/straventa/tegas"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/straventa/tegas/releases/download/v0.3.0/tegas-macos-arm64"
      sha256 "bfb45f7df88ad7cd4e062a49982b9fb578c9677df1e3d7de00ef75d70dcfe1a9"
    end
    on_intel do
      url "https://github.com/straventa/tegas/releases/download/v0.3.0/tegas-macos-x86_64"
      sha256 "78c60c15db9db05bd2a5511c78d76d0ad6cacc05a23c8972c8ce606f2c420920"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/straventa/tegas/releases/download/v0.3.0/tegas-linux-arm64"
      sha256 "f5ebc3b43cf1e5f7c8d833856089efb98294094283ade37f655517664e4a27d6"
    end
    on_intel do
      url "https://github.com/straventa/tegas/releases/download/v0.3.0/tegas-linux-x86_64"
      sha256 "9826131629117dd0fcead0680145a8e639b8c33bd7393c12293fe360d575e2d7"
    end
  end

  resource "notices" do
    url "https://github.com/straventa/tegas/releases/download/v0.3.0/THIRD-PARTY-NOTICES.txt"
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
