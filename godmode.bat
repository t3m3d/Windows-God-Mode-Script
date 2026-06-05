@echo off
REM godmode.bat — create the Windows "God Mode" (All Tasks) folder on the
REM current user's Desktop. Double-click it, then open the new folder to get
REM a flat list of every Control Panel task.
set "GM=%USERPROFILE%\Desktop\GodMode.{ED7BA470-8E54-465E-825C-99712043E01C}"
mkdir "%GM%" 2>nul && echo Created God Mode folder on the Desktop. || echo Already exists (or could not create).
