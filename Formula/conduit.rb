class Conduit < Formula
  desc "TUI for monitoring Bitbucket Cloud pipelines"
  homepage "https://github.com/lancodev/conduit"
  url "https://github.com/lancodev/conduit/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "ba11ee9c90543df0b4b431de06c85fb65b9ecdcbd91de2719306ee9d38e25886"
  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w"), "-o", bin/"conduit", "."
  end

  test do
    assert_match "conduit", shell_output("#{bin}/conduit --help")
  end
end
