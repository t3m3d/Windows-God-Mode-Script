# Windows God Mode Script

Creates the Windows **"God Mode"** folder on your Desktop — a single folder
that lists **every Control Panel task** in one flat, searchable view.

The trick: name a folder `AnyName.{ED7BA470-8E54-465E-825C-99712043E01C}`.
The leading name is just a label; the `.{CLSID}` suffix is what Windows
turns into the All-Tasks shell view. Nothing is installed or changed — it's
a normal folder you can delete anytime.

## Use it

**`godmode.bat`** — plain Windows, no dependencies. Double-click it, then
open the new `GodMode` folder on your Desktop.

```bat
mkdir "%USERPROFILE%\Desktop\GodMode.{ED7BA470-8E54-465E-825C-99712043E01C}"
```

One-liner: paste that `mkdir` line into `cmd` and press Enter.

**`godmode.ks`** — a [KryptScript](https://krypton-lang.org/kryptscript.html)
version (the same task written in the Krypton language). Run it with the
Krypton toolchain's script runner:

```
kr godmode.ks
```

`kr.exe` compiles the script to a temp executable, runs it, and cleans up —
so it *feels* like running a script even though Krypton compiles to native.
Requires the Krypton toolchain installed; `godmode.bat` needs nothing.

## Undo

Delete the `GodMode.{…}` folder from your Desktop. That's it.
