cask "hattotto" do
  version "0.14.1"
  sha256 "8b13acbde3b51192424323353e00b8e4d8d033a326cddaa9f762f21f3f544bc4"

  url "https://github.com/somei-san/hattotto/releases/download/v#{version}/Hattotto_0.14.1_universal.dmg"
  name "Hattotto"
  desc "Stickies-style sticky notes desktop app"
  homepage "https://github.com/somei-san/hattotto"

  depends_on :macos

  app "Hattotto.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Hattotto.app"]
  end

  zap trash: "~/Library/Application Support/com.hattotto.app"

  caveats <<~EOS
    #{token} is not signed with an Apple Developer ID.
    The quarantine attribute has been automatically removed during installation.
  EOS
end
