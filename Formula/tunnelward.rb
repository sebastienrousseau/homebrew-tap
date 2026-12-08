# typed: false
# frozen_string_literal: true

# SPDX-FileCopyrightText: 2026 Sebastien Rousseau <sebastienrousseau@users.noreply.github.com>
# SPDX-License-Identifier: GPL-3.0-only
#
# Formula for the sebastienrousseau/tap Homebrew tap. Pre-built per-arch
# binaries from the signed, SLSA-attested GitHub Release. Rendered by
# scripts/render-formula.sh; do not edit the rendered copy by hand.
class Tunnelward < Formula
  desc "Serve AI agents from behind a firewall with no inbound port"
  homepage "https://github.com/sebastienrousseau/tunnelward"
  license "GPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/sebastienrousseau/tunnelward/releases/download/v0.0.30/tunnelward-0.0.30-aarch64-apple-darwin.tar.gz"
      sha256 "e6ef7bdc4e6a5338e7bb76a1cff9048ae4665198a56048788f47651abbbcc1c6"
    else
      url "https://github.com/sebastienrousseau/tunnelward/releases/download/v0.0.30/tunnelward-0.0.30-x86_64-apple-darwin.tar.gz"
      sha256 "d0ce1c6f2a04c082ad1722276386982ba337ca1b3bd008e42d66cc69eef2f83e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/sebastienrousseau/tunnelward/releases/download/v0.0.30/tunnelward-0.0.30-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1de988dfee036f7b26626e1d36fc880081cd16226e8755b9b26727ea2deade16"
    else
      url "https://github.com/sebastienrousseau/tunnelward/releases/download/v0.0.30/tunnelward-0.0.30-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a15e07f5f6f88eb7b7912f4ec6fc76903980f7413cb137acdda5ff80f2519f5a"
    end
  end

  def install
    bin.install "tunnelward"
    (man1/"tunnelward.1").write Utils.safe_popen_read(bin/"tunnelward", "man")
    generate_completions_from_executable(bin/"tunnelward", "completions", shells: [:bash, :zsh, :fish])
  end

  test do
    assert_match "tunnelward #{version}", shell_output("#{bin}/tunnelward --version")
  end
end
