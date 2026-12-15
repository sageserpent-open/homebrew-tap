# Generated with JReleaser 1.27.0 at 2026-12-15T21:07:23.344947244Z

class KineticMerge < Formula
  desc "Merge a heavily refactored codebase and stay sane."
  homepage "https://github.com/sageserpent-open/kineticMerge"
  version "1.26.3"
  license "MIT"

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.26.3/kinetic-merge-1.26.3-linux-x86_64.zip"
    sha256 "798f6b1b6792b4581467677e2eca967c76bd47c0d0dfe35b5ca8e1325a233353"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.26.3/kinetic-merge-1.26.3-osx-aarch_64.zip"
    sha256 "5a44c607e89fe32eb1d4a5ed99a5b64f2c6d6dcf9ef29ae2ffa7d50a3c162194"
  end
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.26.3/kinetic-merge-1.26.3-osx-x86_64.zip"
    sha256 "794bab34ba2cdce850cda28b7112095445c7e3dac612e72772266c70e4bb5085"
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
    assert_match "1.26.3", output
  end
end
