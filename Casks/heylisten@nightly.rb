cask "heylisten@nightly" do
  # Version is nightly-<shortsha>; the tap's update workflow bumps it when Nightly moves,
  # so plain `brew upgrade --cask heylisten@nightly` works (no --greedy).
  version "nightly-973e6a7"
  sha256 "18abc3bb50812569fa976e336549d1f765ba6502672326c82cc31163e9ccec20"

  url "https://github.com/nikolaia/heylisten/releases/download/nightly/heyListen-macos-arm64.zip"
  name "heyListen"
  desc "Local-only meeting transcription and summaries for Norwegian meetings (Nightly)"
  homepage "https://github.com/nikolaia/heylisten"

  conflicts_with cask: "heylisten"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "heyListen.app"
  binary "#{appdir}/heyListen.app/Contents/MacOS/heylisten"

  # Only with `brew uninstall --zap`: the models, meeting transcripts, kept audio and settings.
  # Notes in your notes folder are never touched.
  zap trash: [
    "~/.config/heylisten",
    "~/Library/Application Support/heylisten",
  ]
end
