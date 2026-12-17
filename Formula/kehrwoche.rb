class Kehrwoche < Formula
  # Fetched with git over SSH: the repository is private, a tarball URL would need a token.
  url "ssh://git@github.com/Vibing-Munchies/kehrwoche.git",
      using:    :git,
      tag:      "v0.6.1",
      revision: "a91dfdbb1dac27bf70c728a63935eeb417b544e8"

  depends_on "rust" => :build
  depends_on :macos

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kehrwoche --version")
  end
end
