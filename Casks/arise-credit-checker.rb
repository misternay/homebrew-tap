cask "arise-credit-checker" do
  version "1.0.0"
  sha256 "369f65c0d5298e0181a9d31562a23554d5237ef658cf2a0f4e001c8c46708347"

  url "https://github.com/misternay/arise-credit-checker/releases/download/v#{version}/Arise.Credit-#{version}.zip"
  name "Arise Credit Checker"
  desc "Native macOS menu bar app to track remaining credit on Arise (LiteLLM) API keys"
  homepage "https://github.com/misternay/arise-credit-checker"

  # Unsigned app: Homebrew will pass --no-quarantine so Gatekeeper doesn't block it.
  livecheck do
    url :url
    strategy :github_latest
  end

  app "Arise Credit.app"

  zap trash: [
    "~/Library/Application Support/Arise Credit",
  ]
end
