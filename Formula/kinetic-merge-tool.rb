# Generated with JReleaser 1.27.0 at 2026-12-15T21:07:23.344947244Z

class KineticMergeTool < Formula
  desc "Merge a heavily refactored codebase and stay sane."
  homepage "https://github.com/sageserpent-open/kineticMerge"
  version "1.26.3"
  license "MIT"

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.26.3/kinetic-merge-tool-1.26.3-linux-x86_64.zip"
    sha256 "ec793dc0e2e1e3e83e187b54bca0d4eccad645624a1c8307eeaea008c0e5c94d"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.26.3/kinetic-merge-tool-1.26.3-osx-aarch_64.zip"
    sha256 "738410d56fffe5ff39956a6d5e98f6458a49554f7745fa8de9d159706cff8528"
  end
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.26.3/kinetic-merge-tool-1.26.3-osx-x86_64.zip"
    sha256 "00f984da3489d00a49332ed619d385ff7ebab1e6192f7bd148e12300ee8f6794"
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
    assert_match "1.26.3", output
  end
end
