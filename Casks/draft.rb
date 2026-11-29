# This file is maintained by .github/workflows/bump-draft.yml.
cask "draft" do
  version "0.0.54"

  on_macos do
    sha256 "c6eabdf305f386187642ecf30efddcfebdf1e4713c05bd589db652b47b4421d3"

    url "https://github.com/sebastienrousseau/draft/releases/download/v#{version}/draft_#{version}_universal.pkg"
  end
  on_macos do
    pkg "draft_#{version}_universal.pkg"

    uninstall pkgutil: "com.draftlib.draft"
  end
  on_linux do
    on_arm do
      sha256 "bb1af09e32015f9fa7b091b430c69d5e29f0dace914ff4a2d42b13448dc839ed"
      url "https://github.com/sebastienrousseau/draft/releases/download/v#{version}/draft_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "7601820ecbee979bb83943c6467a866af279abf287670f6c411f8d7c6ef79b81"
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
