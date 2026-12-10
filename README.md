# OrdoDB for Homebrew

Install [OrdoDB](https://emillz.github.io/ordodb-releases/), a fast, friendly
database client for MySQL, MariaDB, PostgreSQL, SQLite, SQL Server and more,
with [Homebrew](https://brew.sh):

```
brew tap emillz/ordodb
brew trust emillz/ordodb
brew install --cask ordodb
```

(`brew trust` is Homebrew's check that you want to use a tap from outside
Homebrew itself. You only run it once.)

OrdoDB updates itself. To remove it:

```
brew uninstall --cask ordodb
```

Add `--zap` to also remove its settings and saved connections.

**First launch:** OrdoDB is not yet signed with an Apple Developer ID, so
macOS says it cannot check the app. Open **System Settings → Privacy &
Security**, scroll down and click **Open Anyway**.
[Help for every macOS version](https://github.com/emillz/ordodb-releases#installing).

Problems: [open an issue](https://github.com/emillz/ordodb-releases/issues).
