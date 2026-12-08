# This file is maintained by .github/workflows/bump-draft.yml.
cask "draft" do
  version "0.0.58"

  on_macos do
    sha256 "e66d3f03a07b518ccc36e41d9ba24c78f996fb240b4919d29c204ef3042c527d"

    url "https://github.com/sebastienrousseau/draft/releases/download/v#{version}/draft_#{version}_universal.pkg"
  end
  on_macos do
    pkg "draft_#{version}_universal.pkg"

    uninstall pkgutil: "com.draftlib.draft"
  end
  on_linux do
    on_arm do
      sha256 "26233a5c11152152b5f0daac96edef7bc5fb7950f2cd1bd841e28fbe95d09c19"
      url "https://github.com/sebastienrousseau/draft/releases/download/v#{version}/draft_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "d9a4b4ac9aba8f4871347d84b132d1f129f610d2b3e5b407f5d73e7955aaf322"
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
