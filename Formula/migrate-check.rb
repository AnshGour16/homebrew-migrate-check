class MigrateCheck < Formula
  desc "Static analyzer for unsafe Postgres migrations"
  homepage "https://github.com/AnshGour16/migrate-check"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/AnshGour16/migrate-check/releases/download/v0.2.2/migrate-check_darwin_amd64.tar.gz"
      sha256 "ed4c18fb8d0979bd48a1200e04f484b8554100458f46604268fe170515d9ad66"
    end
    on_arm do
      url "https://github.com/AnshGour16/migrate-check/releases/download/v0.2.2/migrate-check_darwin_arm64.tar.gz"
      sha256 "e32faf4c5e1867412683d96b9f8d7069153372ac65812d850990bf566a9041cc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/AnshGour16/migrate-check/releases/download/v0.2.2/migrate-check_linux_amd64.tar.gz"
      sha256 "da91628134801f68a924b70ccefa329145b9371f98cce2846af62a0d29fdda3a"
    end
    on_arm do
      url "https://github.com/AnshGour16/migrate-check/releases/download/v0.2.2/migrate-check_linux_arm64.tar.gz"
      sha256 "47fc690144f4425875d1362d54fad51f8134cee54950c00a9073e5daf3d6e79f"
    end
  end

  def install
    bin.install "migrate-check"
  end

  test do
    assert_match "0.2.2", shell_output("#{bin}/migrate-check version")
  end
end
