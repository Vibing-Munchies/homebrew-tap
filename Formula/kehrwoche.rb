class Kehrwoche < Formula
  # Fetched with git over SSH: the repository is private, a tarball URL would need a token.
  url "ssh://git@github.com/Vibing-Munchies/kehrwoche.git",
      using:    :git,
      tag:      "v0.6.0",
      revision: "c87c82f537e969f4c3d72750bd03e92c5a7e67a2"

  depends_on "rust" => :build
  depends_on :macos

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kehrwoche --version")
  end
end
