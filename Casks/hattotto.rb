cask "hattotto" do
  version "0.15.0"
  sha256 "973ffaaff9c45cdd1200beb6c92512f0313a8451aa6d2c5a6a6c8cfdecd9e3c9"

  url "https://github.com/somei-san/hattotto/releases/download/v#{version}/Hattotto_0.15.0_universal.dmg"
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
