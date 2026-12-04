cask "dockersweep" do
  version "0.1.6"
  sha256 "f09a535f76672ba587a030dbe282128b8616aad45bc96bef95812eb33732634a"

  url "https://github.com/marcel-breuer/docker-sweep/releases/download/v#{version}/DockerSweep-#{version}-arm64.zip"
  name "DockerSweep"
  desc "Local macOS menu bar utility for monitoring and safely cleaning Docker storage"
  homepage "https://github.com/marcel-breuer/docker-sweep"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "DockerSweep.app"

  zap trash: [
    "~/Library/Application Support/DockerSweep",
    "~/Library/Logs/DockerSweep",
    "~/Library/Preferences/dev.marcelbreuer.dockersweep.plist",
    "~/Library/Saved Application State/dev.marcelbreuer.dockersweep.savedState",
  ]

  caveats <<~EOS
    Releases produced by the DockerSweep release workflow are signed with
    Developer ID and notarized by Apple. Older releases published before
    that workflow may not be. Verify the published SHA-256 checksum before
    installation.
  EOS
end
