# Generated with JReleaser 1.27.0 at 2026-12-08T13:13:21.273380242Z

class KineticMerge < Formula
  desc "Merge a heavily refactored codebase and stay sane."
  homepage "https://github.com/sageserpent-open/kineticMerge"
  version "1.26.1"
  license "MIT"

  if OS.linux? && Hardware::CPU.intel?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.26.1/kinetic-merge-1.26.1-linux-x86_64.zip"
    sha256 "0ed857d1ce96e2a3dda2324a77d46490bc6ef79cac25d72fc70c95893ac167b2"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.26.1/kinetic-merge-1.26.1-osx-aarch_64.zip"
    sha256 "d45968cbf95adb4e464522733bc35e44da79e584f0dc24800eabb37306384f02"
  end
  if OS.mac? && Hardware::CPU.intel?
    url "https://github.com/sageserpent-open/kineticMerge/releases/download/v1.26.1/kinetic-merge-1.26.1-osx-x86_64.zip"
    sha256 "ccd8b96acf725932a31e89583ea97b85a6a2faac0be304e607311f721e04315d"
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
    assert_match "1.26.1", output
  end
end
