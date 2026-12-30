class Tegas < Formula
  desc "Strict document format: check, export and verify"
  homepage "https://github.com/straventa/tegas"
  version "0.4.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/straventa/tegas/releases/download/v0.4.1/tegas-macos-arm64"
      sha256 "c191814aa3c8d761985420df45e2a4a5d8c26f4283a41b39b391e3e3f5e3e667"
    end
    on_intel do
      url "https://github.com/straventa/tegas/releases/download/v0.4.1/tegas-macos-x86_64"
      sha256 "7439123a9f9138fe92c1349298f7e5e5c9a058ffd4f0d07ef0696c59e3f18302"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/straventa/tegas/releases/download/v0.4.1/tegas-linux-arm64"
      sha256 "e7710868118814f7991c8e7f2cecd770142c7606001efd94a0ebf138d2c7505f"
    end
    on_intel do
      url "https://github.com/straventa/tegas/releases/download/v0.4.1/tegas-linux-x86_64"
      sha256 "e74030714638eeed0734d913aee1350b2bdfa7a660fff94aaabbe72dbc21ad78"
    end
  end

  resource "notices" do
    url "https://github.com/straventa/tegas/releases/download/v0.4.1/THIRD-PARTY-NOTICES.txt"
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
