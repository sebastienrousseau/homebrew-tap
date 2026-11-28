# This file is maintained by .github/workflows/bump-draft.yml.
cask "draft" do
  version "0.0.53"

  on_macos do
    sha256 "b180b696c13c35fcc11b5b329925afbfa0982d488a4893f96c0ec6ab75ecc35e"

    url "https://github.com/sebastienrousseau/draft/releases/download/v#{version}/draft_#{version}_universal.pkg"
  end
  on_macos do
    pkg "draft_#{version}_universal.pkg"

    uninstall pkgutil: "com.draftlib.draft"
  end
  on_linux do
    on_arm do
      sha256 "0040e78de46c76ef0e25f93eebaa0633f655ce059828d58a2f7f6f7bcc4ce7e2"
      url "https://github.com/sebastienrousseau/draft/releases/download/v#{version}/draft_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "0f21cac51ebe688f74cdadc9fdcf2f342bcaf6ecdac45cbcedbc0da9e455ea3c"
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
