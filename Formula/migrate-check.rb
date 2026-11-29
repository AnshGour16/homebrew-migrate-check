class MigrateCheck < Formula
  desc "Static analyzer for unsafe Postgres migrations"
  homepage "https://github.com/AnshGour16/migrate-check"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/AnshGour16/migrate-check/releases/download/v0.2.1/migrate-check_darwin_amd64.tar.gz"
      sha256 "9ea52716f19953b9197f0db2a57858fff74ebdeee4b936b8dbe3a8bcbea5fda6"
    end
    on_arm do
      url "https://github.com/AnshGour16/migrate-check/releases/download/v0.2.1/migrate-check_darwin_arm64.tar.gz"
      sha256 "b201566a250e60df16157846a169373f9d3feff017baf83a87c4862818b5c736"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/AnshGour16/migrate-check/releases/download/v0.2.1/migrate-check_linux_amd64.tar.gz"
      sha256 "ecd8b7a3ae2af7e72a03288b85d6a7f03c46895ff6f3a689e03ed54165acedcd"
    end
    on_arm do
      url "https://github.com/AnshGour16/migrate-check/releases/download/v0.2.1/migrate-check_linux_arm64.tar.gz"
      sha256 "1e8d72a493a6ce429ed641d7dbdde7dcf911de8c7b925348c1d122bff424d8f8"
    end
  end

  def install
    bin.install "migrate-check"
  end

  test do
    assert_match "0.2.1", shell_output("#{bin}/migrate-check version")
  end
end
