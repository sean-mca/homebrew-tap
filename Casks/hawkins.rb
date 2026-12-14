cask "hawkins" do
  version "0.1.0"
  sha256 "6f1fa86528a3bee3f9b49745adc9bf1ac78b48a403b12d664e28e28f4f1dc7d7"

  url "https://github.com/sean-mca/hawkins/releases/download/v#{version}/Hawkins-#{version}-arm64.zip"
  name "Hawkins"
  desc "AWS FinOps dashboard: cost, trend, explore and rule-based audit"
  homepage "https://github.com/sean-mca/hawkins"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Hawkins.app"

  zap trash: "~/Library/Application Support/Hawkins"

  caveats <<~EOS
    Hawkins is not signed with an Apple Developer ID yet.
    If macOS blocks it on first launch, right-click Hawkins in Applications
    and choose Open.
  EOS
end
