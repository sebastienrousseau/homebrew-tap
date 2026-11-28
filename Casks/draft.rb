# This file is maintained by .github/workflows/bump-draft.yml.
cask "draft" do
  version "0.0.52"

  on_macos do
    sha256 "2291222191462737ae257c8cc04889bc722219e8d02666daf172fda33bd38452"

    url "https://github.com/sebastienrousseau/draft/releases/download/v#{version}/draft_#{version}_universal.pkg"
  end
  on_macos do
    pkg "draft_#{version}_universal.pkg"

    uninstall pkgutil: "com.draftlib.draft"
  end
  on_linux do
    on_arm do
      sha256 "ad79049465f6b30ffced5c3729f0c029e8f154a492371368397337de70bb1afc"
      url "https://github.com/sebastienrousseau/draft/releases/download/v#{version}/draft_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "7677c97392e28ee4798f7e51a57b3a836f90ccef24f0cb332ffa7d8e88977749"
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
