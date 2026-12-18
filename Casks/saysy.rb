cask "saysy" do
  version :latest
  sha256 :no_check

  url "https://github.com/vtensor/saysy/archive/refs/heads/main.tar.gz"
  name "Saysy"
  desc "Voice dictation that types into any app, using your Claude Code or Codex login"
  homepage "https://github.com/vtensor/saysy"

  depends_on macos: ">= :ventura"

  # Saysy is built on your Mac with a stable local signature, so macOS keeps
  # its Microphone and Accessibility grants across updates.
  installer script: {
    executable: "#{staged_path}/saysy-main/mac/install.sh",
  }

  uninstall quit:   "app.saysy.menubar",
            delete: "~/Applications/Saysy.app"

  zap trash: "~/Library/Application Support/Saysy"
end
