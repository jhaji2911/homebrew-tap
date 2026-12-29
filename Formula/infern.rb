class Infern < Formula
  desc "Ask your own documents across your devices with local AI models"
  homepage "https://github.com/jhaji2911/inferN"
  url "https://github.com/jhaji2911/inferN/archive/refs/tags/v0.1.1-beta.tar.gz"
  sha256 "6ed38beb41bbf369c62418afe8d214738d3a55f97c94cd980726f20e428d90a0"
  license "Apache-2.0"

  bottle do
    root_url "https://github.com/jhaji2911/homebrew-tap/releases/download/infern-0.1.0-beta"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "6f86cf0a5e165841d5f3f6928a043a719dfa9114d4df3fd68fea410a0fbe3940"
  end

  depends_on "node" => :build
  depends_on "rust" => :build
  depends_on arch: :arm64
  depends_on :macos

  def fetch
    cd "app" do
      system "npm", "ci", *std_npm_args(prefix: false)
      cd "src-tauri" do
        system "cargo", "fetch", *std_cargo_fetch_args
      end
    end
  end

  def install
    cd "app" do
      system "npm", "run", "tauri", "--", "build", "--bundles", "app", "--", "--locked", "--offline"
      prefix.install "src-tauri/target/release/bundle/macos/inferN.app"
    end
    bin.write_exec_script prefix/"inferN.app/Contents/MacOS/aetherion-app"
    mv bin/"aetherion-app", bin/"infern"
  end

  def caveats
    <<~EOS
      Start inferN with:
        open #{opt_prefix}/inferN.app

      To list it with your other apps:
        ln -sfn #{opt_prefix}/inferN.app ~/Applications/inferN.app

      Answers come from Ollama (https://ollama.com). Install it, then get a model:
        ollama pull qwen3:4b-instruct
    EOS
  end

  test do
    app = prefix/"inferN.app"
    assert_match "com.eentropy.aetherion", (app/"Contents/Info.plist").read
    system "/usr/bin/codesign", "--verify", "--deep", "--strict", app
  end
end
