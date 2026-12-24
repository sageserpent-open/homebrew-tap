# Generated with JReleaser 1.27.0 at 2026-12-24T18:02:02.37336296Z

class KineticMergeTool < Formula
  desc "Merge a heavily refactored codebase and stay sane."
  homepage "https://github.com/sageserpent-open/kineticMerge"
  version "1.27.0"
  license "MIT"

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.27.0/kinetic-merge-tool-1.27.0-linux-x86_64.zip"
    sha256 "c950d6ceb11f5d819b93676bc3ff3bf482585071f50a970919a4427a16bafa25"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.27.0/kinetic-merge-tool-1.27.0-osx-aarch_64.zip"
    sha256 "3038bb12e586ba513d37f559c8ff815c597cf7d070b19a0f20ad4867f39e8963"
  end
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.27.0/kinetic-merge-tool-1.27.0-osx-x86_64.zip"
    sha256 "98f14788f216852917972b705ccb958c996157ba051f98c22b8d083abffa52dc"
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
    assert_match "1.27.0", output
  end
end
