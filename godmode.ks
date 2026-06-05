// godmode.ks — KryptScript: create the Windows "God Mode" (All Tasks)
// folder on the Desktop. Run with:  kr godmode.ks   (or double-click on
// Windows, where .ks is associated with kr.exe).
//
// NOTE: explicit `just run { }` because the Windows kr.exe doesn't yet do
// the POSIX kr top-level auto-wrap. On macOS/Linux you could drop it.
//
// We let cmd.exe expand %USERPROFILE% so we don't have to read it ourselves.
// In a Krypton string, `\` is escaped as `\\` and `"` as `\"`.
just run {
    let clsid = "{ED7BA470-8E54-465E-825C-99712043E01C}"
    let path  = "%USERPROFILE%\\Desktop\\GodMode." + clsid

    let rc = shellRun("mkdir \"" + path + "\" 2>nul")

    if toInt(rc) == 0 {
        kp("Created God Mode folder on the Desktop.")
    } else {
        kp("Already exists (or could not create).")
    }
}
