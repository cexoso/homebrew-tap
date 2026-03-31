cask "inputvoice" do
  version "1.0.0"
  sha256 "aac21dcf30edc2879d4392c5c9364d623f5a9a6651d0fb976f5d0e28d7ef73cf"

  url "https://github.com/cexoso/input-voice/releases/download/v#{version}/InputVoice.zip"
  name "InputVoice"
  desc "macOS menu bar voice input tool — press Fn to dictate"
  homepage "https://github.com/cexoso/input-voice"

  app "InputVoice.app"

  postflight do
    system_command "/usr/bin/open", args: ["-a", "InputVoice"]
  end

  uninstall quit: "com.inputvoice.app"

  zap trash: [
    "~/Library/Preferences/com.inputvoice.app.plist",
  ]
end
