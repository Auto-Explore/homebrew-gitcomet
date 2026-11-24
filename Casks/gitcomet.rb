cask "gitcomet" do
  version "0.3.5"
  arch arm: "arm64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  on_macos do
    on_arm do
      sha256 "f9a09aa43f6305f351bdab2f7bb5ed9a3a29c6781c40a42b72b0aaad11e38488"
    end

    on_intel do
      sha256 "dc37b3f78547bec88e4f5d7bbe131e9f41817e372083352f3f3f5e20c3035f62"
    end

    url "https://github.com/Auto-Explore/GitComet/releases/download/v#{version}/gitcomet-v#{version}-macos-#{arch}.dmg"
    depends_on macos: :sequoia

    app "GitComet.app"
    binary "#{appdir}/GitComet.app/Contents/MacOS/gitcomet", target: "gitcomet"
  end

  on_linux do
    on_arm do
      sha256 "cdcf540b909665b9a14a8d44e880b5be37cdaec4f6340d301eb6098ee575f1b9"
    end

    on_intel do
      sha256 "eb94621d3179af452468a65885f983ffc60b5ef7524ba2641687ad9c03475644"
    end

    url "https://github.com/Auto-Explore/GitComet/releases/download/v#{version}/gitcomet-v#{version}-linux-#{arch}.AppImage"
    container type: :naked

    binary "gitcomet-v#{version}-linux-#{arch}.AppImage", target: "gitcomet"
  end

  name "GitComet"
  desc "Fast, resource-efficient Git GUI written in Rust"
  homepage "https://github.com/Auto-Explore/GitComet"
end
