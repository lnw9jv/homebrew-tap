class Awsctx < Formula
  desc "Switch AWS profiles and regions"
  homepage "https://github.com/lnw9jv/awsctx"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/lnw9jv/awsctx/releases/download/v0.1.0/awsctx_0.1.0_darwin_arm64.tar.gz"
      sha256 "d73552e54f11d17b59e9ce922a3ed124f5f47748a6d795e963554eea91f6e0db"
    end

    on_intel do
      url "https://github.com/lnw9jv/awsctx/releases/download/v0.1.0/awsctx_0.1.0_darwin_amd64.tar.gz"
      sha256 "2be67cb32c62237f4277d5f53d45b780a79aa499e5dee0b2d95fc368b4cc81ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lnw9jv/awsctx/releases/download/v0.1.0/awsctx_0.1.0_linux_arm64.tar.gz"
      sha256 "d11d389cbd9f76c703550c65fe4f7c7c4490cb75c4865ed56bc58ad78edcfb39"
    end

    on_intel do
      url "https://github.com/lnw9jv/awsctx/releases/download/v0.1.0/awsctx_0.1.0_linux_amd64.tar.gz"
      sha256 "3a3841b4254ccd8cb3656e267dfec4145c733fe205c47895097a495177243eca"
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
    assert_equal "awsctx version 0.1.0", shell_output("#{bin}/awsctx --version").strip
  end
end
