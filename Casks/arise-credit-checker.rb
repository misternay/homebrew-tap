cask "arise-credit-checker" do
  version "1.0.0"
  sha256 "369f65c0d5298e0181a9d31562a23554d5237ef658cf2a0f4e001c8c46708347"

  url "https://github.com/misternay/arise-credit-checker/releases/download/v#{version}/Arise.Credit-#{version}.zip"
  name "Arise Credit Checker"
  desc "Native macOS menu bar app to track remaining credit on Arise (LiteLLM) API keys"
  homepage "https://github.com/misternay/arise-credit-checker"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Arise Credit.app"

  caveats <<~EOS
    This app is unsigned (no Apple Developer ID). After install, clear the
    quarantine flag or macOS will report it as "damaged and can't be opened":

        xattr -dr com.apple.quarantine "/Applications/Arise Credit.app"
  EOS

  zap trash: [
    "~/Library/Application Support/Arise Credit",
  ]
end
