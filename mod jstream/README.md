# JStream keypad accessibility patch

This directory includes the authorized modified app source as a text-only decompiled mirror, plus the reproducible transformation and test fixture. Original APK, original signature files, binary art, tracking config and signing keys are excluded from the checkout. The canonical patch build reconstructs the exact vendor inputs from the SHA-pinned upstream APK, applies the changes and checks that the text mirror matches. The original rights and attribution are retained; this is not a new license for the vendor code.

Input: Apps4Flip's JStream catalog https://beta.apps4flip.com/apps; exact APK SHA256 296944b278da2a342f8fe7f3ad05160861b4f794403a4db961abde4dafafa1c3, v2.1.7 (38), package com.android.cts.jstream. The original vendor's app is Yossie's Apps, LLC, com.brochos.jstream. The project owner confirms permission to modify and redistribute from the respective app developer. The Shomer-style UI uses compact cards, visible D-pad focus, and a persisted Appearance setting for Light, Dark, and Follow system. This patch changes local APK manifest ID to com.shomer.jstream and retains the original internal class and resource namespace. Original manifest declares Google Play Billing, but this exact APK had no discovered active billing client, purchase SKU, subscription, or donation path. The unused manifest declaration is removed without modifying account, entitlement, or ad behavior. Vendor API compatibility is not claimed.

Run in an isolated directory (JDK 21, official Android Build Tools 37.0.0):

    ./build.sh /tmp/jstream-local-build /absolute/path/to/android-37.0

The output is unsigned. The CI artifact contains only the verified aligned unsigned APK and proof after both native test passes. Production signing is performed outside public CI. The manual CI checks use only transient build/test files and a disposable test certificate, with external IPv4 and IPv6 guest egress denied before installation. The test replaces the disposable guest catalog with two synthetic station rows pointing to closed loopback port 9; it verifies High/Radio category and favorite selection without any real media. No uploaded APK/source artifact.

## 2.1.8 keypad follow-up

- Player footer is a hint-only left Menu, OK Play/Stop, right Stations bar for native physical keys. Station browser provides left Refresh and right Menu; existing visible settings/options are consolidated in the Menu tab, with no top ActionBar.
- Corrected the legacy ICY transport's Host port, query preservation, read timeout, case-insensitive headers and bounded redirect handling. Updated only Geula.FM and JRoot Radio's packaged seed URLs from the original developer's public directory. Actual station playback remains a device-side test; provider responses were not verified.
- Acceptance checks exercise synthetic loopback HTTP headers/redirects and 240×320 Android 11 keypad flows at two densities without any real audio fetch or activation.

## 2.1.9 catalog reliability

- Complete original developer directory snapshot, checked 2026-12-29: 37 records, 10 marked active. Existing databases merge newer versions atomically on upgrade; favorites, unknown rows and newer revisions are preserved. Future different catalog URLs are authoritative. Directory refresh uses its verified HTTPS endpoint.
- Four exact same-station provider-published URL corrections: Kol Chai Music, JEN, JewishMusic Stream and Jewish Radio Network. Geula.FM, JRoot Radio, Radio Kol Bramah (Lakewood WMDI, not the Israeli station), Kol Haneshama, Shira24 and Toker retain the current original JStream directory addresses. The older JRoot playlist's IP differs from the current host so it is not substituted. No guessed provider address.
- The official Kol Chai Music endpoint returned HTTP 200 AAC headers. Remaining cloud reachability checks on nonstandard ports were inconclusive; actual playback on the Flip 2 remains the user's test. No media was downloaded or played from any provider.

- On default legacy mode, JRoot Radio and Kol Chai Music now start with direct Android native playback (the two reported indefinite Preparing stalls). Other stations keep their original engine and receive one exact-station native fallback only for actual legacy compatibility errors. Explicit HTTP, TLS/security/DNS and non-audio document failures are terminal; per-attempt ownership fences late callbacks and bounds Preparing. Existing manual native preference remains unchanged.
- Fixed Geula.FM's raw HTML title issue: bounded plain-text only, using the original developer's HTTPS title metadata service. Synthetic loopback playback and document/rejection paths are exercised without external audio.

## 2.1.10 station selection and Toker endpoint

- Station lookup uses a separate bounded attempt, independent of the catalog/metadata serial queue. Missing or unreadable station records terminate with a clear error; a 10-second lookup deadline and existing 25-second player deadline are distinct. Stale callbacks cannot take over a newer selection.
- Toker FM exact active station now uses the broadcaster-published HTTPS audio endpoint, confirmed by its public configuration and response headers. A future different vendor URL is left intact. The vendor still marks 10 of 37 records active; retired entries are not silently reactivated.
- Native synthetic tests exercise stall timeout and the case where a selected cached station disappears from the database. Live station playback and physical Flip 2 behavior remain unverified.

## 2.1.12 station list cleanup

- Retire Talkline Communications (both legacy IDs), Geula.FM, JRoot Radio, and Radio Kol Chai Music at the owner's request. Eight stations remain on fresh installs, including Shira24 and JM in the AM.
- Database v4 removes only those five IDs regardless of provider revision, preserves Favorites records and all other station rows, and skips those IDs during live directory refresh. Older installs still receive the existing v2 and v3 migrations.
- Tests use synthetic audio and isolated offline Android 11 instances; this is a catalog change, not a claim of live playback verification.

## 2.1.11 retired station recovery

- Restore canonical Talkline Communications and JM in the AM with broadcaster-published HTTPS endpoints confirmed by audio response headers. Preserve the original IDs and favorites; leave duplicate inactive streams retired.
- The database v3 migration restores the exact row once and respects future provider revisions and replacement URLs. Existing catalog state is not reset. The 37 vendor records still contain 10 marked active; Talkline and JM in the AM are two supplemental stations.
- Independent alternate-network HEAD audit: all 47 documented endpoints tested, 12 endpoints returned 200 audio headers. A subsequent official NSN HTTPS header-only check also returned 200 audio/mpeg. Geula returned 401; JRoot timed out. These are transport observations, not live audio or physical device playback proof. No external audio was requested or played.
