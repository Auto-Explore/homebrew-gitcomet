cask "gitcomet" do
  version "0.3.6"
  arch arm: "arm64", intel: "x86_64"
  os macos: "macos", linux: "linux"

  on_macos do
    on_arm do
      sha256 "6247078c2c39904f69d80e3e20a9481865145ad74890bde7145455734541464e"
    end

    on_intel do
      sha256 "0696fe5aab14088725f7a358572e133c38d25046b240d5199e309d8929f50c47"
    end

    url "https://github.com/Auto-Explore/GitComet/releases/download/v#{version}/gitcomet-v#{version}-macos-#{arch}.dmg"
    depends_on macos: :ventura

    app "GitComet.app"
    binary "#{appdir}/GitComet.app/Contents/MacOS/gitcomet", target: "gitcomet"
  end

  on_linux do
    on_arm do
      sha256 "be0b44d7cae18e8778fdaa7d42b3d5a809b3ea9e8dfd14714b7cae915f19594f"
    end

    on_intel do
      sha256 "e8c16707b02ab92b8b5c2a806b389c6021b0b36aaf4c46fb9d2d7412c3abf6bb"
    end

    url "https://github.com/Auto-Explore/GitComet/releases/download/v#{version}/gitcomet-v#{version}-linux-#{arch}.AppImage"
    container type: :naked

    binary "gitcomet-v#{version}-linux-#{arch}.AppImage", target: "gitcomet"
  end

  name "GitComet"
  desc "Fast, resource-efficient Git GUI written in Rust"
  homepage "https://github.com/Auto-Explore/GitComet"
end
