# Generated with JReleaser 1.27.0 at 2026-12-18T13:30:55.636229964Z

class KineticMergeTool < Formula
  desc "Merge a heavily refactored codebase and stay sane."
  homepage "https://github.com/sageserpent-open/kineticMerge"
  version "1.26.4"
  license "MIT"

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.26.4/kinetic-merge-tool-1.26.4-linux-x86_64.zip"
    sha256 "4f43887513271290c3c053c20635fdc303b108989ce7ee45df0e8d46732cc65c"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.26.4/kinetic-merge-tool-1.26.4-osx-aarch_64.zip"
    sha256 "92192bdcbac6ebb2d25d442d6c45f6ec5d42ce9cc42c04bd8ec6d7ca9a30ad42"
  end
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.26.4/kinetic-merge-tool-1.26.4-osx-x86_64.zip"
    sha256 "ae197be927e43a4d5cb4d4c1cdc2bead188e07f4ec87d7906f2b2a2eb0fa995e"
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
    assert_match "1.26.4", output
  end
end
