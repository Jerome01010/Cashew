# History

Dated record of how the fork came to be and what happened. Newest at the bottom.

- **Upstream**: Cashew by James Kokoska, `jameskokoska/Cashew`. Fork baseline is upstream `main` at commit `9cfbe50c` ("Add automation link to README"), app version `5.4.3+416`, database schema 46.
- **2026-12-18**: Fork cloned to `Jerome01010/Cashew`. Plan drafted in a chat with Claude: semi-monthly pay (15th/30th), Philippine payday adjustment, pay template with expected income, credit card accounts. Plan reviewed against the code; the file and symbol references checked out (see [ROADMAP.md](ROADMAP.md)).
- **2026-12-18**: `docs/` created and baseline tag `v5.4.3-fork.0` added.
- **2026-12-18**: Phase 0 started. App ID and name changed. The installed Flutter (3.50.2) could not resolve the project's dependencies (`intl ^0.18.1`), so Flutter 3.19.6 was installed inside the project (`.tools/`). The first-run download took about 40 minutes (BITS-throttled) and `pub get` spent about 15 minutes cloning a git dependency. Decided to defer any Flutter upgrade to Phase 4.
