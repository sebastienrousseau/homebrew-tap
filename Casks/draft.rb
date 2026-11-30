# This file is maintained by .github/workflows/bump-draft.yml.
cask "draft" do
  version "0.0.57"

  on_macos do
    sha256 "7bbeaf656eba16724323843cdf965b2c4ff06861fe233eb9033caaffb00c3937"

    url "https://github.com/sebastienrousseau/draft/releases/download/v#{version}/draft_#{version}_universal.pkg"
  end
  on_macos do
    pkg "draft_#{version}_universal.pkg"

    uninstall pkgutil: "com.draftlib.draft"
  end
  on_linux do
    on_arm do
      sha256 "7aecf520c13575c9a64d261681a839a892686e392ed8dcd3fe8b72d128571e4b"
      url "https://github.com/sebastienrousseau/draft/releases/download/v#{version}/draft_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "e6465bc4e71634c7d8d9c43a604b8f0592be21853b728edd77071a95326faf7b"
      url "https://github.com/sebastienrousseau/draft/releases/download/v#{version}/draft_#{version}_linux_amd64.tar.gz"
    end
  end
  on_linux do
    binary "draft"
  end

  name "draft"
  desc "Turn research papers into grounded Markdown drafts"
  homepage "https://github.com/sebastienrousseau/draft"
end
