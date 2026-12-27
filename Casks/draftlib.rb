# This file is maintained by .github/workflows/bump-draft.yml.
cask "draftlib" do
  version "0.0.62"

  on_macos do
    sha256 "0b10726a2948ab03ec604fc16635491f9b7a329495530a4999083b7847c98b5f"

    url "https://github.com/sebastienrousseau/draft/releases/download/v#{version}/draft_#{version}_universal.pkg"
  end
  on_macos do
    pkg "draft_#{version}_universal.pkg"

    uninstall pkgutil: "com.draftlib.draft"
  end
  on_linux do
    on_arm do
      sha256 "e8cfc4e8e1a1dc20b5fcc475db551cb3c9fecd186b2a9558e302fe42f7f3b7ea"
      url "https://github.com/sebastienrousseau/draft/releases/download/v#{version}/draft_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "8af2cfbc52d2ea81ab3269af4eea363af739dbe688019db18eef4a0cdaa36f46"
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
