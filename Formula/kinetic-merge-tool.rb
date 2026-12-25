# Generated with JReleaser 1.27.0 at 2026-12-25T21:23:25.520043202Z

class KineticMergeTool < Formula
  desc "Merge a heavily refactored codebase and stay sane."
  homepage "https://github.com/sageserpent-open/kineticMerge"
  version "1.27.1-DIAGRAM-SPIKE-RC1-PREVIEW.diagram.2026-12-25T2038.06cd0d21"
  license "MIT"

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.27.1-DIAGRAM-SPIKE-RC1-PREVIEW.diagram.2026-12-25T2038.06cd0d21/kinetic-merge-tool-1.27.1-DIAGRAM-SPIKE-RC1-PREVIEW.diagram.2026-12-25T2038.06cd0d21-linux-x86_64.zip"
    sha256 "8f256a873e725d85ffa98ccc46cba16b27fa103c6e472bf57ad53a7d1dcd3f14"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.27.1-DIAGRAM-SPIKE-RC1-PREVIEW.diagram.2026-12-25T2038.06cd0d21/kinetic-merge-tool-1.27.1-DIAGRAM-SPIKE-RC1-PREVIEW.diagram.2026-12-25T2038.06cd0d21-osx-aarch_64.zip"
    sha256 "e79762ee3e9e4a3b8c2e61cc6fd300400c95abc4100b42e12a5c344b8b6d8402"
  end
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.27.1-DIAGRAM-SPIKE-RC1-PREVIEW.diagram.2026-12-25T2038.06cd0d21/kinetic-merge-tool-1.27.1-DIAGRAM-SPIKE-RC1-PREVIEW.diagram.2026-12-25T2038.06cd0d21-osx-x86_64.zip"
    sha256 "4337b84c568814421f9ed091689ba24d59a74c414ca668af707893354d1c37d5"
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
    assert_match "1.27.1-DIAGRAM-SPIKE-RC1-PREVIEW.diagram.2026-12-25T2038.06cd0d21", output
  end
end
