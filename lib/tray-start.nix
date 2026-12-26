# SPDX-License-Identifier: MIT OR Apache-2.0
# What the tray unit runs, on both planes: it waits for the bar's tray host to take its name on the session bus and only then
# starts the program, which fails when there is nobody to register with. `gdbus wait` is woken by the bus itself and has no
# time-out. The wait is part of the service rather than an `ExecStartPre`, so that the session target never waits for the bar.
{
  pkgs,
  program,
  gdbus ? "${pkgs.lib.getBin pkgs.glib}/bin/gdbus",
}:
pkgs.writeShellScript "cmxr-tray-when-watched" ''
  ${gdbus} wait --session org.kde.StatusNotifierWatcher && exec ${program}
''
