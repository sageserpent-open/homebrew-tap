# Generated with JReleaser 1.28.0 at 2027-01-01T13:20:13.225413036Z

class KineticMergeTool < Formula
  desc "Merge a heavily refactored codebase and stay sane."
  homepage "https://github.com/sageserpent-open/kineticMerge"
  version "1.28.0"
  license "MIT"

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.28.0/kinetic-merge-tool-1.28.0-linux-x86_64.zip"
    sha256 "301f3f7c545f5a40a8860a81892c0700298c511908be729bdca85c7f14c1f261"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.28.0/kinetic-merge-tool-1.28.0-osx-aarch_64.zip"
    sha256 "16ad5d9c03a29f25daaba188656a89f018afc99fc325809969484ee99c8c26bc"
  end
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.28.0/kinetic-merge-tool-1.28.0-osx-x86_64.zip"
    sha256 "8d43fb10ee2474565472e696d6ae7c1519536e0d0a633d0e39342deaf4137ff9"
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
    assert_match "1.28.0", output
  end
end
