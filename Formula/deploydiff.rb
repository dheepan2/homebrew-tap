class Deploydiff < Formula
  desc "Understand Kubernetes deployment changes before they happen"
  homepage "https://github.com/dheepan2/deploydiff"
  version "0.1.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/dheepan2/deploydiff/releases/download/v0.1.5/deploydiff_v0.1.5_darwin_arm64.tar.gz"
      sha256 "4f87098a1a892276a14dc852720faab37814b76ce7b75c16627be94d14f62d25"
    end

    on_intel do
      url "https://github.com/dheepan2/deploydiff/releases/download/v0.1.5/deploydiff_v0.1.5_darwin_amd64.tar.gz"
      sha256 "a83d0f1e8f4d5d8b86f35a4fb4f51cd8a8d6ac63247bd5062fd75e99a7c44f51"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dheepan2/deploydiff/releases/download/v0.1.5/deploydiff_v0.1.5_linux_arm64.tar.gz"
      sha256 "b13490737157cf6b0a54d53fe425892e6410fcc55351ebf909729b1c1849885a"
    end

    on_intel do
      url "https://github.com/dheepan2/deploydiff/releases/download/v0.1.5/deploydiff_v0.1.5_linux_amd64.tar.gz"
      sha256 "aba4c2944decce6f50f5dca2620944a792f0f02f04614bf3e2476b04e4baca56"
    end
  end

  def install
    bin.install "deploydiff"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/deploydiff version")
  end
end
