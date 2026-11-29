cask "thock" do
  version "1.24.0"
  sha256 "8bacab2231bc1a78f86b3e90d7228ef9928136d888b83ea0ccfec08c217225f1"

  url "https://github.com/kamillobinski/thock/releases/download/#{version}/Thock-#{version}.zip"
  name "Thock"
  desc "Thock your mac keyboard"
  homepage "https://github.com/kamillobinski/thock"

  auto_updates true

  app "Thock.app"
  binary "thock-cli"

  postflight_steps do
    run "xattr",
        args: ["-cr", "{{appdir}}/Thock.app"]
  end

  caveats <<~EOS
    Happy thocking!

    Launch: open -a Thock
    CLI: thock-cli
  EOS
end
