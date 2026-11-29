# Generated with JReleaser 1.27.0 at 2026-11-29T20:26:34.844871739Z

class KineticMergeTool < Formula
  desc "Merge a heavily refactored codebase and stay sane."
  homepage "https://github.com/sageserpent-open/kineticMerge"
  version "1.26.0"
  license "MIT"

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.26.0/kinetic-merge-tool-1.26.0-linux-x86_64.zip"
    sha256 "a14c82f44770c9fe300db19863cc071b22ad13f7bd7e322407e09ca38faad2da"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.26.0/kinetic-merge-tool-1.26.0-osx-aarch_64.zip"
    sha256 "7260f5460218b2ea4021ad406e4cc22acbfca86ecd89f76797ac769419dd6f15"
  end
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.26.0/kinetic-merge-tool-1.26.0-osx-x86_64.zip"
    sha256 "39313e41ad37e0a5a0bec6ca9609d69fa39c083ba1839101ad7e7ee707a8a316"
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
    assert_match "1.26.0", output
  end
end
