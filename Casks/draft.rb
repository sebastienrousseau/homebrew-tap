# This file is maintained by .github/workflows/bump-draft.yml.
cask "draft" do
  version "0.0.55"

  on_macos do
    sha256 "ebde05a0691e9b7b4a98817a6ba1c04646f6902a145963e59e22b07188b2d1f7"

    url "https://github.com/sebastienrousseau/draft/releases/download/v#{version}/draft_#{version}_universal.pkg"
  end
  on_macos do
    pkg "draft_#{version}_universal.pkg"

    uninstall pkgutil: "com.draftlib.draft"
  end
  on_linux do
    on_arm do
      sha256 "2fd6d4cc6303657acaef17f0a8fd8b6b7e85a0eacf698d66e56583d589f76f07"
      url "https://github.com/sebastienrousseau/draft/releases/download/v#{version}/draft_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "e53c5b19fd4a7b1f17727ac169f42aacc43320c1fbefd868dd57b951dbb2f8c9"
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
