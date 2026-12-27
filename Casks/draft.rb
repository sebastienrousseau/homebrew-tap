# This file is maintained by .github/workflows/bump-draft.yml.
cask "draft" do
  version "0.0.61"

  on_macos do
    sha256 "69c348d4d0ce19e0253ca0890bf969aa1bb8b958bfb0e828a80501463012fd61"

    url "https://github.com/sebastienrousseau/draft/releases/download/v#{version}/draft_#{version}_universal.pkg"
  end
  on_macos do
    pkg "draft_#{version}_universal.pkg"

    uninstall pkgutil: "com.draftlib.draft"
  end
  on_linux do
    on_arm do
      sha256 "357eebd0770bcb044905c231d458b8aca252e91b519549ec2ea62ad19526f046"
      url "https://github.com/sebastienrousseau/draft/releases/download/v#{version}/draft_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "4752b5d95ee4b040d776687898bde2cd00e14ee92675e9844725557b6f493fef"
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
