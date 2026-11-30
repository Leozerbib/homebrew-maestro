cask "maestro" do
  version "0.11.0"
  sha256 "0e241ab1d9ffec170296896e0cffc588285e7e7f18f196365eab19677a1fa526"

  url "https://github.com/Leozerbib/homebrew-maestro/releases/download/maestro-v#{version}/Maestro-#{version}-arm64.zip"
  name "Maestro"
  desc "Cockpit for coding agents (Claude Code, Codex, OpenCode, Antigravity)"
  homepage "https://github.com/Leozerbib/homebrew-maestro"

  # Le tap porte aussi les releases `tactus-v…` : pas de :github_latest. Forme à confirmer par
  # `brew livecheck --cask` (lot B) ; sinon `url` + `regex` sur la page des releases.
  livecheck do
    url "https://github.com/Leozerbib/homebrew-maestro/releases"
    regex(/^maestro-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  conflicts_with cask: ["maestro@beta", "maestro@dev"]
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Maestro.app"

  # Seulement ce qui appartient à l'app Electron : jamais ~/.maestro (données du serveur).
  zap trash: [
    "~/Library/Application Support/Maestro",
    "~/Library/Caches/dev.maestro.app",
    "~/Library/Preferences/dev.maestro.app.plist",
    "~/Library/Saved Application State/dev.maestro.app.savedState",
  ]

  caveats <<~EOS
    Maestro n'est pas signé par un compte Apple Developer : macOS refuse de l'ouvrir.
    Si tu fais confiance à cette archive, lève la quarantaine de cette version, une fois :
      xattr -dr com.apple.quarantine "#{appdir}/Maestro.app"
    ou lance-le une fois, puis Réglages Système > Confidentialité et sécurité >
    « Ouvrir quand même ». Sur un Mac géré, si un outil de l'entreprise le bloque,
    passe par l'IT : ne contourne rien.
    Mac sans droits admin : installe dans ton dossier d'apps,
      brew install --cask --appdir=~/Applications leozerbib/maestro/maestro
    Au premier lancement, et à la première ouverture de chaque mise à jour, macOS peut
    demander ton mot de passe pour le trousseau (« Maestro Safe Storage ») : saisis-le et
    choisis « Toujours autoriser ». Tes connecteurs n'en dépendent plus : leur clé est gardée
    à part et survit aux mises à jour.

    Maestro is not signed with an Apple Developer account, so macOS blocks it. If you
    trust this archive, clear the quarantine once:
      xattr -dr com.apple.quarantine "#{appdir}/Maestro.app"
    or use System Settings > Privacy & Security > "Open Anyway".
    Without admin rights, install with --appdir=~/Applications.
  EOS
end
