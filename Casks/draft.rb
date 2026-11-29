# This file is maintained by .github/workflows/bump-draft.yml.
cask "draft" do
  version "0.0.56"

  on_macos do
    sha256 "269b086690114d39e1e7d9a03a6bbad55ad5475cc06447b8e4fb5f633279eeff"

    url "https://github.com/sebastienrousseau/draft/releases/download/v#{version}/draft_#{version}_universal.pkg"
  end
  on_macos do
    pkg "draft_#{version}_universal.pkg"

    uninstall pkgutil: "com.draftlib.draft"
  end
  on_linux do
    on_arm do
      sha256 "41b99e25a284581190f2d35d915ec76bc5c9535c455b91fdb662600ffac6354a"
      url "https://github.com/sebastienrousseau/draft/releases/download/v#{version}/draft_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "99979a415ff77498b98f8e14bb78d9b36f4babb3e44919436df1509085aa8b74"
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
