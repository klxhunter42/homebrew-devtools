class Ccmanager < Formula
  desc "Multi-LLM CLI session manager (Codex, Gemini, Claude)"
  homepage "https://github.com/kbwo/ccmanager"
  url "https://github.com/kbwo/ccmanager/archive/refs/tags/v2.9.3.tar.gz"
  sha256 "e58a3f2991236bd57608d7adc7d6b28cd36fac4c809bf59bbaa0b0ea192352cf"
  license "MIT"

  depends_on "node" => :build

  def install
    # ติดตั้ง deps (local) และ build ตัว CLI
    system "npm", "ci"
    system "npm", "run", "build"

    # เอาไฟล์ทั้งหมดไปไว้ libexec (ปลอดภัย/เป็นระเบียบ)
    libexec.install Dir["*"]

    # wrapper script ให้เรียกด้วยคำสั่ง ccm
    (bin/"ccm").write <<~SH
      #!/bin/bash
      exec node "#{libexec}/dist/cli.js" "$@"
    SH
    chmod 0755, bin/"ccm"
  end

  test do
    assert_match "--help", shell_output("#{bin}/ccm --help")
  end
end
