## Layout

| Path | Content |
|------|---------|
| `/var/www/ravebsd` | Application code, `node_modules`, Chromium (`.playwright`) |
| `/home/yunohost.app/ravebsd/data` | `settings.json`, `shelf.json`, `stats.json`, browser profile |
| `/home/yunohost.app/ravebsd/books` | Downloaded eBooks |
| `/home/yunohost.app/ravebsd/audiobooks` | Downloaded audiobooks |
| `/home/yunohost.app/ravebsd/downloads` | Spare folder, e.g. to share with qBittorrent |

Logs: `journalctl -u ravebsd` (or the YunoHost admin → Services → ravebsd).

## Access control

Two layers apply:

1. **YunoHost permission** (SSO portal). Default after install: admins only.
2. **RaveBSD's own mode** (admin panel → Access): Just me / Friends and family / Public.

For a public instance, give the `visitors` group the RaveBSD permission. For a private one, use `all_users`.

The `/api/v1/search` endpoint with `X-API-Key` is also behind the YunoHost permission. To use it from scripts, add the `visitors` group to the permission and rely on RaveBSD's API keys.

## Updates

Update through YunoHost. The built-in `update.sh` and "Check now" button of RaveBSD target Docker installs and should not be used here.

## Notes

The sources RaveBSD queries host content under varying licences. Make sure your use complies with the law where you and your users live.
