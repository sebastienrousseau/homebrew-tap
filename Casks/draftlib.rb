# This file is maintained by .github/workflows/bump-draft.yml.
cask "draftlib" do
  version "0.0.63"

  on_macos do
    sha256 "6c320396e36b77433fb1c83051fe23dd530d719ece0df9fe1dc4e44957f3ab13"

    url "https://github.com/sebastienrousseau/draft/releases/download/v#{version}/draft_#{version}_universal.pkg"
  end
  on_macos do
    pkg "draft_#{version}_universal.pkg"

    uninstall pkgutil: "com.draftlib.draft"
  end
  on_linux do
    on_arm do
      sha256 "de396218471eba457233990be6192a1d3dda5c1bba4c897c624150e5bae5ee2b"
      url "https://github.com/sebastienrousseau/draft/releases/download/v#{version}/draft_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "97177ed875cad5c841dc4f3edcc5c148fb84468b2b8f0f49b41fbe9468f74da2"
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
