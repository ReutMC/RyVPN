# ryvpn-portable

RyVPN's single-file Windows build. The release workflow packs the built
app into `app.zip` here (a placeholder is committed so the package builds
without it) and compiles this command into one executable that carries
everything: run it and it unpacks the app into
`%LOCALAPPDATA%\RyVPN\portable\app`, starts it with
`--data-dir=%LOCALAPPDATA%\RyVPN\portable\user-data`, and waits. The data
folder is the app's own, so unpacking a new version keeps the accounts and
settings.
