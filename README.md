# GT Plus

Standalone cross-platform editor for vMix GT Title Designer templates (`.gtzip` files).
Extends the functionality of the built-in vMix GT Title Designer.

Built with [Avalonia UI](https://avaloniaui.net/) - runs on Windows, macOS, and Linux.

---

## macOS fork

The macOS build is a self-contained `GTPlus.app`. Move it to Applications and
open it from Finder. Use **Open With › GTPlus** on a `.gtzip` file to associate
it with the editor. The app is locally signed; public distribution requires
Developer ID signing and notarization.

### macOS controls

- Command+O / S / Shift+S: open, save, save as.
- Command+Z / Shift+Z: undo and redo.
- Command+C / V / D: copy, paste and duplicate.
- Command+N: new HD document; Command+W: close the window.
- Two finger scrolling: pan the canvas in either direction.
- Pinch: zoom around the pointer. Command or Control plus scrolling also zooms.
- The Fit button centers the document in the workspace.

### Build the app

On macOS with the .NET 10 SDK installed:

```bash
./macos/build-app.sh osx-arm64
# Intel: ./macos/build-app.sh osx-x64
```

The app is written to `dist/macos/GTPlus.app`. Set `DOTNET` to the SDK
executable path if it is not on PATH. The script refuses to overwrite an
existing app at the destination. An optional second argument selects a
different output directory.

## Prerequisites

- [.NET 10 SDK](https://dotnet.microsoft.com/download/dotnet/10.0) or newer

---

## Running (dev)

```bash
cd src/GtPlus
dotnet run
```

Then use **File › Open** to load a `.gtzip` file.

---

## Building a release binary

Run the build script from the repository root:

```powershell
./build.ps1
```

### Options

| Command | Effect |
| --- | --- |
| `./build.ps1` | Bump patch, build all platforms |
| `./build.ps1 -Bump Minor` | Bump minor (patch resets to 0) |
| `./build.ps1 -Bump Major` | Bump major (minor and patch reset to 0) |
| `./build.ps1 -Bump None` | Rebuild the current version in place |
| `./build.ps1 -SetVersion 1.0.0` | Build an exact version |
| `./build.ps1 -Rid win-x64` | Build a subset of platforms |
| `./build.ps1 -NoArchive` | Skip the `.zip` / `.tar.gz` step |
| `./build.ps1 -NoBundleNative` | Leave Skia/HarfBuzz beside the executable |

Windows cannot set the Unix executable bit, so the Linux and macOS binaries need
`chmod +x GTPlus-<version>` after extraction.

### Manual publish

```bash
dotnet publish src/GtPlus -c Release -r win-x64 --self-contained -p:PublishSingleFile=true -o dist/win-x64
```

Substitute `linux-x64`, `osx-x64` or `osx-arm64` for other platforms.

---

## GTZIP format

See [GTZIP-Format.md](GTZIP-Format.md) for full format documentation.

---