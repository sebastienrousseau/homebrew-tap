# This file is maintained by .github/workflows/bump-draft.yml.
cask "draft" do
  version "0.0.59"

  on_macos do
    sha256 "e773ae6c9d46f243cd40add58b9590f45a632e5bccd9cdc20029e286f89a801f"

    url "https://github.com/sebastienrousseau/draft/releases/download/v#{version}/draft_#{version}_universal.pkg"
  end
  on_macos do
    pkg "draft_#{version}_universal.pkg"

    uninstall pkgutil: "com.draftlib.draft"
  end
  on_linux do
    on_arm do
      sha256 "9ff7615139ded9f2a47728cacf27735810a97288a71281e906a37459a56dc65f"
      url "https://github.com/sebastienrousseau/draft/releases/download/v#{version}/draft_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "be155d61fb9aba8863e9f470590ac7cf03f361945f92813ee901ae639102fd11"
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
