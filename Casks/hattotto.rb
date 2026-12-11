cask "hattotto" do
  version "0.14.2"
  sha256 "bbe053138f84f0d83d633452728e289b9b639c69facb38d564d891cd308e74f4"

  url "https://github.com/somei-san/hattotto/releases/download/v#{version}/Hattotto_0.14.2_universal.dmg"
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
