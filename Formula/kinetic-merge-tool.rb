# Generated with JReleaser 1.27.0 at 2026-12-14T16:11:02.655865882Z

class KineticMergeTool < Formula
  desc "Merge a heavily refactored codebase and stay sane."
  homepage "https://github.com/sageserpent-open/kineticMerge"
  version "1.26.2"
  license "MIT"

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.26.2/kinetic-merge-tool-1.26.2-linux-x86_64.zip"
    sha256 "885a339c1184991d67c9b80f292937bf4c3848fe8bdb7f121d2ac856ec4d9cd5"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.26.2/kinetic-merge-tool-1.26.2-osx-aarch_64.zip"
    sha256 "ee4af3f8d13787dc2c7b73f6d5c1671d693029ccf0e271ca5acb12bf72f6321e"
  end
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.26.2/kinetic-merge-tool-1.26.2-osx-x86_64.zip"
    sha256 "b6c60ec78f6fb7ec356a4e373a7b8254a49221bac99d61f122728865bcd99786"
  end


  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/kinetic-merge-tool" => "kinetic-merge-tool"
  end

  def post_install
    if OS.mac?
      Dir["#{libexec}/lib/**/*.dylib"].each do |dylib|
        chmod 0664, dylib
        MachO::Tools.change_dylib_id(dylib, "@rpath/#{File.basename(dylib)}")
        MachO.codesign!(dylib)
        chmod 0444, dylib
      end
    end
  end

  test do
    output = shell_output("#{bin}/kinetic-merge-tool --version")
    assert_match "1.26.2", output
  end
end
