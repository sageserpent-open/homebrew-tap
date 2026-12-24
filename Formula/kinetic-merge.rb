# Generated with JReleaser 1.27.0 at 2026-12-24T18:02:02.37336296Z

class KineticMerge < Formula
  desc "Merge a heavily refactored codebase and stay sane."
  homepage "https://github.com/sageserpent-open/kineticMerge"
  version "1.27.0"
  license "MIT"

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.27.0/kinetic-merge-1.27.0-linux-x86_64.zip"
    sha256 "ed0e627f046a445b650dfd6cffb27bbe091960da877790b9d6a3a8c55a2ee99f"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.27.0/kinetic-merge-1.27.0-osx-aarch_64.zip"
    sha256 "aa2792ac9177569abdd6b8111491eb169e68006813a154ec4f3fd65e1232a5a9"
  end
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.27.0/kinetic-merge-1.27.0-osx-x86_64.zip"
    sha256 "2cd949e5f9728eeff9dc20d12776eccf4d6650adfd093a8e45ada90a23903366"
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
    assert_match "1.27.0", output
  end
end
