# Generated with JReleaser 1.27.0 at 2026-12-26T09:03:15.306687712Z

class KineticMergeTool < Formula
  desc "Merge a heavily refactored codebase and stay sane."
  homepage "https://github.com/sageserpent-open/kineticMerge"
  version "1.27.1-PREVIEW.diagram.2026-12-26T0827.d5c88ee4"
  license "MIT"

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.27.1-PREVIEW.diagram.2026-12-26T0827.d5c88ee4/kinetic-merge-tool-1.27.1-PREVIEW.diagram.2026-12-26T0827.d5c88ee4-linux-x86_64.zip"
    sha256 "c6976c3c1fb161510cb6e381e0b6d39365d6e9bd318f9450de0cbaa019b00f42"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.27.1-PREVIEW.diagram.2026-12-26T0827.d5c88ee4/kinetic-merge-tool-1.27.1-PREVIEW.diagram.2026-12-26T0827.d5c88ee4-osx-aarch_64.zip"
    sha256 "5882befcf270f5bb01d9c9c96cce89181153b9ca0462388bcf71512dacefd407"
  end
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.27.1-PREVIEW.diagram.2026-12-26T0827.d5c88ee4/kinetic-merge-tool-1.27.1-PREVIEW.diagram.2026-12-26T0827.d5c88ee4-osx-x86_64.zip"
    sha256 "b2e8dda00faa02ea057543e1d90e0ecefe7c48990184f5a4e8943401a7f86fc7"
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
    assert_match "1.27.1-PREVIEW.diagram.2026-12-26T0827.d5c88ee4", output
  end
end
