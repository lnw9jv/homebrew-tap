# lnw9jv Homebrew tap

Install [awsctx](https://github.com/lnw9jv/awsctx) to switch AWS profiles and regions
on macOS or Linux (ARM64 or x86-64).

```sh
brew install lnw9jv/tap/awsctx
awsctx --version
```

Follow the [shell setup instructions](https://github.com/lnw9jv/awsctx#shell-integration-required)
to switch profiles in your current shell. Homebrew installs completion scripts
for Bash, Zsh and Fish.

## Update or remove

```sh
brew update
brew upgrade awsctx
brew uninstall awsctx
```

The [release workflow](https://github.com/lnw9jv/awsctx/actions/workflows/release.yml)
generates [the formula](Formula/awsctx.rb) from published checksums.
[Report installation problems](https://github.com/lnw9jv/awsctx/issues) in the awsctx repository.
