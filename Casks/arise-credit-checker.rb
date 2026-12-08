cask "arise-credit-checker" do
  version "1.2.0"
  sha256 "5f5019ab2ef3ecf6c39406ab62eec24a6c3e46c1df68cd06bef5fb4d0fd0f541"

  url "https://github.com/misternay/arise-credit-checker/releases/download/v#{version}/Arise.Credit-#{version}.zip"
  name "Arise Credit Checker"
  desc "Menu bar app to track remaining credit on Arise (LiteLLM) API keys"
  homepage "https://github.com/misternay/arise-credit-checker"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Arise Credit.app"

  zap trash: "~/Library/Application Support/Arise Credit"

  caveats <<~EOS
    This app is unsigned (no Apple Developer ID). After install, clear the
    quarantine flag or macOS will report it as "damaged and can't be opened":

        xattr -dr com.apple.quarantine "/Applications/Arise Credit.app"
  EOS
end
