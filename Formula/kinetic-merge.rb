# Generated with JReleaser 1.27.0 at 2026-12-26T09:03:15.306687712Z

class KineticMerge < Formula
  desc "Merge a heavily refactored codebase and stay sane."
  homepage "https://github.com/sageserpent-open/kineticMerge"
  version "1.27.1-PREVIEW.diagram.2026-12-26T0827.d5c88ee4"
  license "MIT"

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.27.1-PREVIEW.diagram.2026-12-26T0827.d5c88ee4/kinetic-merge-1.27.1-PREVIEW.diagram.2026-12-26T0827.d5c88ee4-linux-x86_64.zip"
    sha256 "3de0ca8d4bc252f4280fdf4d82f7370476478770e5f8d5b382bcbdff6c35ec21"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.27.1-PREVIEW.diagram.2026-12-26T0827.d5c88ee4/kinetic-merge-1.27.1-PREVIEW.diagram.2026-12-26T0827.d5c88ee4-osx-aarch_64.zip"
    sha256 "1879ac7c87afffee1df514f75854af793cf5aefbed3d5e7335dca4b864a5e0b5"
  end
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.27.1-PREVIEW.diagram.2026-12-26T0827.d5c88ee4/kinetic-merge-1.27.1-PREVIEW.diagram.2026-12-26T0827.d5c88ee4-osx-x86_64.zip"
    sha256 "deeb665fda5a100ae1761c8345d4de0006e8b26ac1d130e0038f3bc73bd9e714"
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
    assert_match "1.27.1-PREVIEW.diagram.2026-12-26T0827.d5c88ee4", output
  end
end
