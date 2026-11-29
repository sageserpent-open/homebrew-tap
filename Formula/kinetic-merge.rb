# Generated with JReleaser 1.27.0 at 2026-11-29T20:26:34.844871739Z

class KineticMerge < Formula
  desc "Merge a heavily refactored codebase and stay sane."
  homepage "https://github.com/sageserpent-open/kineticMerge"
  version "1.26.0"
  license "MIT"

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.26.0/kinetic-merge-1.26.0-linux-x86_64.zip"
    sha256 "4a6a2ab1689dbe31a0b23292eb3e095117e765c210d517e82afb52f97bbbd42c"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.26.0/kinetic-merge-1.26.0-osx-aarch_64.zip"
    sha256 "1b85207b00b75ebbf8baaed1949bdd4d8710e0b131143231f71e37a1929390a7"
  end
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.26.0/kinetic-merge-1.26.0-osx-x86_64.zip"
    sha256 "6c2dee10095df268cbaa831ea5355283de7afaeb80a34bee2de32103d7b9bb8e"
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
    assert_match "1.26.0", output
  end
end
