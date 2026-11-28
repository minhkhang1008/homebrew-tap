# Homebrew Cask for Zalo-next (for a personal tap, not homebrew/cask).
#
# Publish: create the GitHub repo `minhkhang1008/homebrew-tap`, copy this file to
# `Casks/zalo-next.rb` there, then users run:
#
#   brew install --cask minhkhang1008/tap/zalo-next
#
# Renamed from `ctdozlite-next` (see `cask_renames.json` at the tap root, so `brew upgrade` moves old
# installs here). `version` and both `sha256` values are updated by the project's release workflow
# (.github/workflows/ci-release.yml, "Update Homebrew tap") from the release's SHA256SUMS.txt.
# The app is ad-hoc signed (not notarized), so postflight clears the quarantine flag that
# Homebrew adds; otherwise Gatekeeper would block the first launch.
cask "zalo-next" do
  arch arm: "arm64", intel: "x86_64"

  version "0.5.0"
  sha256 arm:   "3e92b141e4fbf628721d4e05f07da290a088c3f2aff903d5a7e521cce57eeba3",
         intel: "46080a7a5a716d9be6b4709d4bdfdb2aa2e90fdbe18f386dc7a711526f9dc8a1"

  url "https://github.com/minhkhang1008/zalo-next/releases/download/v#{version}/zalo-next-#{version}-macos-#{arch}.dmg"
  name "Zalo-next"
  desc "Lightweight native Zalo desktop client written in Rust"
  homepage "https://github.com/minhkhang1008/zalo-next"

  depends_on macos: :big_sur

  # The app updates itself from GitHub Releases.
  auto_updates true

  app "Zalo-next.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Zalo-next.app"]
  end

  zap trash: "~/Library/Application Support/ctdozlite"
end
