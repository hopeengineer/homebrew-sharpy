# Sharpy for Mac, from the terminal: brew install --cask hopeengineer/sharpy/sharpy
#
# The app, the `sharpy` command, and everything Sharpy needs, all of it downloaded as it installs.
# Optional models can be left out by name, before the same command:
#   HOMEBREW_SHARPY_WITHOUT=makemusic,replica
cask "sharpy" do
  version "1.0,1252"
  sha256 "fff672a29e2c5d70b402411afd6bf05c406041dec0bd1b1441cbaa3a5d5b3baf"

  url "https://sharpy.live/updates/#{version.csv.second}/Sharpy-#{version.csv.first}.dmg"
  name "Sharpy"
  desc "Context-aware agentic video editor"
  homepage "https://sharpy.live/"

  livecheck do
    url "https://sharpy.live/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Sharpy.app"
  binary "#{appdir}/Sharpy.app/Contents/Resources/bin/sharpy"

  # Everything Sharpy needs, downloaded into its own folder and nowhere else.
  # HOMEBREW_SHARPY_WITHOUT is read by the command itself.
  postflight_steps do
    run "Sharpy.app/Contents/Resources/bin/sharpy",
        args:           ["setup"],
        base:           :appdir,
        must_succeed:   false,
        print_stdout:   true,
        network_access: true,
        writable_paths: ["Library/Application Support/Sharpy"],
        writable_base:  :home
  end

  uninstall quit: "com.hopeengineer.sharpy"

  caveats <<~EOS
    Sharpy is installed. To open it:

      open -a Sharpy

    If the download was cut short, this goes on from where it was:

      sharpy setup

    For an AI agent, Sharpy's tools over MCP:

      #{appdir}/Sharpy.app/Contents/Resources/bin/sharpy-mcp
  EOS
end
