# This file is maintained by .github/workflows/bump-draft.yml.
cask "draft" do
  version "0.0.51"

  on_macos do
    sha256 "9290ce678769da49a59c3d3fd2e12fa65f99a3b00447719b5d69d89e8e1108cc"

    url "https://github.com/sebastienrousseau/draft/releases/download/v#{version}/draft_#{version}_universal.pkg"
  end
  on_macos do
    pkg "draft_#{version}_universal.pkg"

    uninstall pkgutil: "com.draftlib.draft"
  end
  on_linux do
    on_arm do
      sha256 "5f2f7db26f7bfbd3b9a61fcee68e8a3e5741f92bb1ec17a02c91958301265f4f"
      url "https://github.com/sebastienrousseau/draft/releases/download/v#{version}/draft_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "eacc43288b6c87c686103e0d2b6cecd5bb7dc2f91c6fd4a2675c934b48cda80e"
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
