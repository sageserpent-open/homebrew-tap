# Generated with JReleaser 1.27.0 at 2026-12-18T13:30:55.636229964Z

class KineticMerge < Formula
  desc "Merge a heavily refactored codebase and stay sane."
  homepage "https://github.com/sageserpent-open/kineticMerge"
  version "1.26.4"
  license "MIT"

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.26.4/kinetic-merge-1.26.4-linux-x86_64.zip"
    sha256 "f187978597788526f307be671cbc7f869e0d31c8cce291ab615108cd22154b4a"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.26.4/kinetic-merge-1.26.4-osx-aarch_64.zip"
    sha256 "4723cea7f4b09d7aa85b100d776b2045eb9bd8742eed2bf4c3c480583df79d04"
  end
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.26.4/kinetic-merge-1.26.4-osx-x86_64.zip"
    sha256 "81be409f48f1db3fa575e40ffa623a03fac0f56949094c5320845ceb41d8b506"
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
    assert_match "1.26.4", output
  end
end
