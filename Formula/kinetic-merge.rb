# Generated with JReleaser 1.27.0 at 2026-12-14T16:11:02.655865882Z

class KineticMerge < Formula
  desc "Merge a heavily refactored codebase and stay sane."
  homepage "https://github.com/sageserpent-open/kineticMerge"
  version "1.26.2"
  license "MIT"

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.26.2/kinetic-merge-1.26.2-linux-x86_64.zip"
    sha256 "03d9f2bd67826a607a69c33461cca45173e7b2e481dd110a12032e8a5d4b66c3"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.26.2/kinetic-merge-1.26.2-osx-aarch_64.zip"
    sha256 "adbf8653c03bbdc119a06b492ca3cc44c6fe2eb08665b1cc68d7a4bbd1540d9c"
  end
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.26.2/kinetic-merge-1.26.2-osx-x86_64.zip"
    sha256 "a7cb3a1ff6967cdadc4b3ee255cc7dd0aeebd058e7d0da4592b1d24cde5ec2d6"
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
    assert_match "1.26.2", output
  end
end
