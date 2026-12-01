cask "blanco" do
  version "0.1.7"
  sha256 "cd727de9c78ec5e48bdc6bc6df1111f89185870e6a7c5fba7633742b555741df"

  url "https://github.com/zanmato/blanco/releases/download/v#{version}/blanco-macos-arm64.tar.gz"
  name "Blanco"
  desc "SQL editor"
  homepage "https://github.com/zanmato/blanco"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :big_sur"

  app "Blanco.app"

  # The app is not notarized, so strip the quarantine flag added on download
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Blanco.app"]
  end

  zap trash: "~/Library/Application Support/blanco"
end
