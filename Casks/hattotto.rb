cask "hattotto" do
  version "0.16.0"
  sha256 "41fc80c680d0758a65f007c5fdf53263084a7e8582a2820c54cd2a9705eef590"

  url "https://github.com/somei-san/hattotto/releases/download/v#{version}/Hattotto_0.16.0_universal.dmg"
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
