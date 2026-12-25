# Generated with JReleaser 1.27.0 at 2026-12-25T21:23:25.520043202Z

class KineticMerge < Formula
  desc "Merge a heavily refactored codebase and stay sane."
  homepage "https://github.com/sageserpent-open/kineticMerge"
  version "1.27.1-DIAGRAM-SPIKE-RC1-PREVIEW.diagram.2026-12-25T2038.06cd0d21"
  license "MIT"

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.27.1-DIAGRAM-SPIKE-RC1-PREVIEW.diagram.2026-12-25T2038.06cd0d21/kinetic-merge-1.27.1-DIAGRAM-SPIKE-RC1-PREVIEW.diagram.2026-12-25T2038.06cd0d21-linux-x86_64.zip"
    sha256 "23004f4458c7c8768c1f56e11687b7b2635f83c2ab3cb4534ecc4c4bdd9aa803"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.27.1-DIAGRAM-SPIKE-RC1-PREVIEW.diagram.2026-12-25T2038.06cd0d21/kinetic-merge-1.27.1-DIAGRAM-SPIKE-RC1-PREVIEW.diagram.2026-12-25T2038.06cd0d21-osx-aarch_64.zip"
    sha256 "088b9ffc0e19f665f6f930bd15035ee7a39b34289dcb0101752d72c5977f0c27"
  end
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.27.1-DIAGRAM-SPIKE-RC1-PREVIEW.diagram.2026-12-25T2038.06cd0d21/kinetic-merge-1.27.1-DIAGRAM-SPIKE-RC1-PREVIEW.diagram.2026-12-25T2038.06cd0d21-osx-x86_64.zip"
    sha256 "902f176d0054707d079ef45e224724b8274c75de1f650fc492bd26c549dcf2f1"
  end


  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/kinetic-merge" => "kinetic-merge"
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
    output = shell_output("#{bin}/kinetic-merge --version")
    assert_match "1.27.1-DIAGRAM-SPIKE-RC1-PREVIEW.diagram.2026-12-25T2038.06cd0d21", output
  end
end
