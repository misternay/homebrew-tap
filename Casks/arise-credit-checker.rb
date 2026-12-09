cask "arise-credit-checker" do
  version "1.2.1"
  sha256 "f777dac32d15e1e105853da33cd2cc062c35c88f43b121ef459786a2694af8b3"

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
