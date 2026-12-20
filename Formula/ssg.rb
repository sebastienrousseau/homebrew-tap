# typed: false
# frozen_string_literal: true

# SPDX-License-Identifier: Apache-2.0 OR MIT
#
# Homebrew formula for SSG, Static Site Generator.
#
# Rendered from packaging/homebrew/ssg.rb in static-site-generator by
# scripts/render-packaging.sh, which fills in the version and each
# archive's SHA-256 at release time. Each release attaches the result
# as ssg.rb, and github.com/sebastienrousseau/homebrew-tap copies it,
# so users install with:
#
#   brew install sebastienrousseau/tap/ssg

class Ssg < Formula
  desc "Fast, SEO-optimised, WCAG-compliant static site generator"
  homepage "https://github.com/sebastienrousseau/static-site-generator"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/sebastienrousseau/static-site-generator/releases/download/v0.0.77/ssg-v0.0.77-aarch64-apple-darwin.tar.gz"
      sha256 "4347fb343a3f13ea5df9abbf5b36fe1ddae3d410f13d042afb1918c35f273e24"
    end
    on_intel do
      url "https://github.com/sebastienrousseau/static-site-generator/releases/download/v0.0.77/ssg-v0.0.77-x86_64-apple-darwin.tar.gz"
      sha256 "5404cfbea8c9f0f0b4eb19482562aa203e26f27c56e88222f6c8cd18aebab48e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sebastienrousseau/static-site-generator/releases/download/v0.0.77/ssg-v0.0.77-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2f0d711c3ad920f75bd40c56a05c84358cd128eae1cf79b450c1d6a784b27090"
    end
    on_intel do
      url "https://github.com/sebastienrousseau/static-site-generator/releases/download/v0.0.77/ssg-v0.0.77-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4e2633b0eb55bdfeac9f585e1b1f32a8f5d4b12fcf6eaaa36593982db5a55452"
    end
  end

  def install
    bin.install "ssg"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ssg --version")
  end
end
