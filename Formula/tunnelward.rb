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
      url "https://github.com/sebastienrousseau/tunnelward/releases/download/v0.0.31/tunnelward-0.0.31-aarch64-apple-darwin.tar.gz"
      sha256 "f4f61c131871cfc6ca69308e9b88aa93656245c78f86d915bbfd42f949e83f0d"
    else
      url "https://github.com/sebastienrousseau/tunnelward/releases/download/v0.0.31/tunnelward-0.0.31-x86_64-apple-darwin.tar.gz"
      sha256 "b1460e4f592cca7cf82c789a1c07dd111fb1fac349b555828298badb08a68c4b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/sebastienrousseau/tunnelward/releases/download/v0.0.31/tunnelward-0.0.31-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7eba0d2a58bb3aa2ee7a2b6fd4190dd31b05e59621d60e21632e38a00cdcbc08"
    else
      url "https://github.com/sebastienrousseau/tunnelward/releases/download/v0.0.31/tunnelward-0.0.31-x86_64-unknown-linux-musl.tar.gz"
      sha256 "38a395627fc1a17e85019ff13b4e9e4a183770caaf01f8b3b5c34c8e819ee64b"
    end
  end

  def install
    bin.install "tunnelward"
    (man1/"tunnelward.1").write Utils.safe_popen_read(bin/"tunnelward", "man")
    generate_completions_from_executable(bin/"tunnelward", "completions")
  end

  test do
    assert_match "tunnelward #{version}", shell_output("#{bin}/tunnelward --version")
  end
end
