# Generated with JReleaser 1.28.0 at 2027-01-01T13:20:13.225413036Z

class KineticMerge < Formula
  desc "Merge a heavily refactored codebase and stay sane."
  homepage "https://github.com/sageserpent-open/kineticMerge"
  version "1.28.0"
  license "MIT"

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.28.0/kinetic-merge-1.28.0-linux-x86_64.zip"
    sha256 "0a906a140303206f6c452d34570f61c0fe043c57d91663216a15dd2787946f1b"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.28.0/kinetic-merge-1.28.0-osx-aarch_64.zip"
    sha256 "b000f732f30c9a582de6942839c68b080aaafaf13f3e010778fc8277a47b3ac7"
  end
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.28.0/kinetic-merge-1.28.0-osx-x86_64.zip"
    sha256 "05fe08d030c7219f5a4b1da5b31c57323e71239dae7bf38f65944258392d1b8f"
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
    assert_match "1.28.0", output
  end
end
