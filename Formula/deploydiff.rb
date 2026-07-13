class Deploydiff < Formula
  desc "Understand Kubernetes deployment changes before they happen"
  homepage "https://github.com/dheepan2/deploydiff"
  version "0.1.6"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/dheepan2/deploydiff/releases/download/v0.1.6/deploydiff_v0.1.6_darwin_arm64.tar.gz"
      sha256 "4b4a72f7f173992f1c29c9efd03719ccf0676f4a227160527d8d0cc8eddd3e3d"
    end

    on_intel do
      url "https://github.com/dheepan2/deploydiff/releases/download/v0.1.6/deploydiff_v0.1.6_darwin_amd64.tar.gz"
      sha256 "302f07eec54855e3ebda5de6c91eaa3672617ead5bd5fb44877a49bc4749ebb6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dheepan2/deploydiff/releases/download/v0.1.6/deploydiff_v0.1.6_linux_arm64.tar.gz"
      sha256 "ccb16c707b9a708b32dafa5b425a24a09bef1f766239283420a00a670865693c"
    end

    on_intel do
      url "https://github.com/dheepan2/deploydiff/releases/download/v0.1.6/deploydiff_v0.1.6_linux_amd64.tar.gz"
      sha256 "ab41aa30e88fe75e5bcd40ac69d9695766cfb20e01c8467bea75f26aa39c0ec7"
    end
  end

  def install
    bin.install "deploydiff"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/deploydiff version")
  end
end
