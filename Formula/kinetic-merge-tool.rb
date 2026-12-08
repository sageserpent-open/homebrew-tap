# Generated with JReleaser 1.27.0 at 2026-12-08T13:13:21.273380242Z

class KineticMergeTool < Formula
  desc "Merge a heavily refactored codebase and stay sane."
  homepage "https://github.com/sageserpent-open/kineticMerge"
  version "1.26.1"
  license "MIT"

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.26.1/kinetic-merge-tool-1.26.1-linux-x86_64.zip"
    sha256 "d36e73f102d47c0381340d4762d743c14b688747e7fb76fb47f68769bc9e53eb"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.26.1/kinetic-merge-tool-1.26.1-osx-aarch_64.zip"
    sha256 "1ae9e35865d586afae6ae4f36bb1227f807d793f45ffe6e8d8ec1ac50b76290c"
  end
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.26.1/kinetic-merge-tool-1.26.1-osx-x86_64.zip"
    sha256 "0a7db2cd1a7347377c68e66ae3684cea5350f00bf364d9d29fd994ab83adb440"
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
    assert_match "1.26.1", output
  end
end
