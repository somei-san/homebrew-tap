cask "hattotto" do
  version "0.14.0"
  sha256 "8789cf17fd873bcb2c26fd0bd56afe87839d8183e2ba957f997f242a06787657"

  url "https://github.com/somei-san/hattotto/releases/download/v#{version}/Hattotto_0.14.0_universal.dmg"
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
