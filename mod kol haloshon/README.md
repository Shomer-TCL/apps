# Kol Halashon 2.53 — Shomer package-only edition

This is the initial identity-only repackaging of the owner-supplied Apps4Flip Kol Halashon Android application. The original Kol Halashon developers retain their authorship; the owner confirmed permission to modify and redistribute this app. No UI, features, catalog, playback implementation, permissions, SDK levels or navigation have been redesigned.

- Original application ID: `com.android.cts.khl.kiosk`
- New installation ID: `com.shomer.kolh`
- Original class namespace retained: `com.khl.kiosk`
- Version: 2.53 (253); min SDK 9, target SDK 28
- Exact input SHA-256: `6acf66f5a27e2e5298b95694ba87676b12be8dd3a888e132d449d7217cfa6305`

The guarded local rebuild changes only manifest and resource-table package identity, and the original app-owned sandbox path constants and stale BuildConfig ID. All other ZIP payload entries and resources remain byte-identical. The misleadingly named embedded AndroidKhlDb.mp3 is a SQLite catalog database, not audio.

## Reproduce

Obtain the exact APK directly from its authorized supplier; the input and full database are not committed here. Place it as `original.apk` in a fresh work directory alongside pinned Apktool 3.0.3 (`apktool.jar`, SHA-256 `dbf930b076c6b9be08d57c449cacefc3bdd6b71ebd59b3066fc0e1f5b14f9423`). Supply Android Build Tools 37.0.0:

```bash
bash 'mod kol haloshon/build.sh' /path/to/work /path/to/android-37.0
```

The output is unsigned; the manual workflow verifies the exact payload with a disposable test key on an isolated Android 11 240×320 emulator with network egress blocked. No actual lecture or other content is selected or fetched. The existing Shomer release signing is performed separately after successful verification. Physical Flip 2 testing remains the owner's responsibility.
