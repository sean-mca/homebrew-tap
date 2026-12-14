cask "hawkins" do
  version "0.2.0"
  sha256 "072691a4d29f28243295600a847f931227213506a36727ab2d0256e7e9f26e7a"

  url "https://github.com/sean-mca/hawkins/releases/download/v#{version}/Hawkins-#{version}-arm64.zip"
  name "Hawkins"
  desc "AWS FinOps dashboard: cost, trend, explore and rule-based audit"
  homepage "https://github.com/sean-mca/hawkins"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Hawkins.app"

  zap trash: "~/Library/Application Support/Hawkins"

  caveats <<~EOS
    Hawkins is not signed with an Apple Developer ID yet.
    If macOS blocks it on first launch, right-click Hawkins in Applications
    and choose Open.
  EOS
end
