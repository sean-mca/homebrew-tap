cask "hawkins" do
  version "0.3.0"
  sha256 "f6c9046904abe2ef34bc9f37a34e97a996651c1c74846fef297582cb4af04c4c"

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
