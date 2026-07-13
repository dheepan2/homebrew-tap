class Deploydiff < Formula
  desc "Understand Kubernetes deployment changes before they happen"
  homepage "https://github.com/dheepan2/deploydiff"
  version "0.1.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/dheepan2/deploydiff/releases/download/v0.1.2/deploydiff_v0.1.2_darwin_arm64.tar.gz"
      sha256 "a23731750aba5220390a598a19a2815a40f2c78fc5ca257b39d81f831e2e86b9"
    end

    on_intel do
      url "https://github.com/dheepan2/deploydiff/releases/download/v0.1.2/deploydiff_v0.1.2_darwin_amd64.tar.gz"
      sha256 "453e7bf64fbce50b588b4f10eaa12ccdf22303b5944de44f2dba6f7e44615810"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dheepan2/deploydiff/releases/download/v0.1.2/deploydiff_v0.1.2_linux_arm64.tar.gz"
      sha256 "99f16ced318d4a9a368b28ac1d219865ee92ff734df562db0913f507555aa2bf"
    end

    on_intel do
      url "https://github.com/dheepan2/deploydiff/releases/download/v0.1.2/deploydiff_v0.1.2_linux_amd64.tar.gz"
      sha256 "f029840c64441b98c8b70ecfd356c636534f0447af47c8fabdc406aceaec5fc5"
    end
  end

  def install
    bin.install "deploydiff"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/deploydiff version")
  end
end
