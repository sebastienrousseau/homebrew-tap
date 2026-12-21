# This file is maintained by .github/workflows/bump-draft.yml.
cask "draft" do
  version "0.0.60"

  on_macos do
    sha256 "2e6f6fcb7fd0a653da3d00e405f1ba47d1377804d79de1dfe14947638aab3952"

    url "https://github.com/sebastienrousseau/draft/releases/download/v#{version}/draft_#{version}_universal.pkg"
  end
  on_macos do
    pkg "draft_#{version}_universal.pkg"

    uninstall pkgutil: "com.draftlib.draft"
  end
  on_linux do
    on_arm do
      sha256 "a2cc3a508c5a17425d5228fe5607aac1ca11360058665aaafbfb2aa590cf7995"
      url "https://github.com/sebastienrousseau/draft/releases/download/v#{version}/draft_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "cd974484a297b4e37e4546725cc1e69e67928c18a9c2801f4d1ff0bb19dbf4d8"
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
