class Awsctx < Formula
  desc "Switch AWS profiles and regions"
  homepage "https://github.com/lnw9jv/awsctx"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lnw9jv/awsctx/releases/download/v0.2.0/awsctx_0.2.0_darwin_arm64.tar.gz"
      sha256 "cce671e9aa69fa6e67dd2f989991562d2a1ba1042f6d00a2d5b733d14b140a43"
    end

    on_intel do
      url "https://github.com/lnw9jv/awsctx/releases/download/v0.2.0/awsctx_0.2.0_darwin_amd64.tar.gz"
      sha256 "4108fe78742a00e5534c4eee200efce9d854b8a3a9e44916f02e94354ffc1088"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lnw9jv/awsctx/releases/download/v0.2.0/awsctx_0.2.0_linux_arm64.tar.gz"
      sha256 "f3622a9dc41112e80e1b0f6f1601b07d885b1d0cd88ff2fafdb26f7d95aa931b"
    end

    on_intel do
      url "https://github.com/lnw9jv/awsctx/releases/download/v0.2.0/awsctx_0.2.0_linux_amd64.tar.gz"
      sha256 "76c908100adfb69aad03697afb70d468627c5478b346c0922986e9876ec1786a"
    end
  end

  def install
    bin.install "awsctx"
    generate_completions_from_executable bin/"awsctx", "completion", shells: [:bash, :zsh, :fish]
  end

  def caveats
    <<~EOS
      Enable profile switching in your shell startup file:
        Bash: eval "$(awsctx shell-init bash)"
        Zsh:  eval "$(awsctx shell-init zsh)"
        Fish: awsctx shell-init fish | source
    EOS
  end

  test do
    assert_equal "awsctx version 0.2.0", shell_output("#{bin}/awsctx --version").strip
  end
end
