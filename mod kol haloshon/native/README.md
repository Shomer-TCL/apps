# Kol Halashon 2.54 — Shomer native redesign candidate, **not a release**

Authorized baseline: Shomer package-only 2.53 (253), installation ID `com.shomer.kolh`.
Input SHA256 `1a95cf2a48667d5a1c4e39b61fa41ffabe84362d027d380a3ce4d2f426b1b3fd`.
Owner confirmed modification/redistribution of that binary; original Kol Halashon authorship
is unchanged. The original vendor Java source is unavailable. This directory contains only
new native UI/integration source and compile-only public field/method descriptors of the
five exact existing compatibility classes. The old DEX, images, resource table, and catalog
are retained byte-for-byte; vendor code and assets are **not** checked into source control.

## Implementation and preserved flows

| Original component | Native implementation |
|---|---|
| MainMenu, KhlBrowser | Home, archive/search/live/bookmarks/downloads, fixed physical soft keys, stable semantic selection, system/default + Shomer Light/Dark, independent Auto/Hebrew/English UI language and text alignment |
| FolderBrowser, FileBrowser | exact provider parent ID/path fallback, folder/leaf counts, video-only filter, recycled rows, cached file list, folder and file selection/bookmarks |
| SearchMenu, GetSearchText, SearchResultsBrowser | Topic/Rabbi/Daf HaYomi/Parasha/Moadim/Daily Hafetz Haim, 6 content languages with exact legacy API tags, short ≤15min in the 3 supported categories, exact match, include individual files, grouped results and lazy unique-path hydration, original empty input default clearly shown |
| FileDetails | title, speaker, audio duration/size, separate audio/video playback and download actions according to capability flags, bookmark |
| BookmarkBrowser | legacy folder/file grouped bookmarks, individual and explicitly confirmed group deletion, original serialized classes and keys |
| LocalFilesBrowser, Downloader | Music/Movies/KolHalashon/<speaker>/ legacy paths, offline playback, app-owned DownloadManager jobs (including older versions), duplicate checks, progress/status/cancel, legacy direct cancellable fallback with temporary-file cleanup, safe confirmed deletion, media scan |
| LiveMenu | audio/video and live/replay categories, protected selection via masked original access-code check, invalid code rejected before resolving a media URI |
| KhlMediaPlayer, BackgroundMusic | native MediaPlayer-owned service; OK play/pause, physical Left/Right ±25 s, elapsed/total, seek to exact time, start over, soft key options/back, video Up fullscreen and Down rotate without focusable transport buttons, letterboxed video, audio focus/call interruption, background audio notification, resume position with old 30-day/near-completion semantics |
| MyApp, DataBaseHelper, Downloader | preserve KhlPrefsFile preferences, exact Java serial compatibility for bookmarks/recent files, original catalog intact (25,919,488 bytes, 184,177 folder rows), atomic write/validated replacement, explicit catalog update/cancel, loading/retry/offline states |

Legacy data files are never overwritten if their old format cannot be read. Existing downloads
are used in place; ordinary new filenames retain the old naming structure, while unsafe or
oversize path components are sanitized. The database is initialized asynchronously. Provider
and path resolution, storage calls and media preparation leave the UI thread. Reusable rows,
bounded parsing/timeouts, coalesced provider work and service-owned native playback replace
the old repeated list inflation, blocking SOAP calls, large pictures and polling/busy loops.

## Fixed provider routes and proof limits

The SOAP endpoint and namespace are unchanged. Exact operations and parameter mappings
from the owner-provided APK: GetFolderChildrenList by ParentID + OnlyVideo and fallback
GetFolderChildrenListByPath; GetFilesForPath; GetFolderRowFromPath; SearchTopic/Rabbi/
DafYomi/Parasha/Moadim/HH and Short suffix on 3 supported categories; GetLiveVideoListWithAccessCode2,
GetNewLiveAudioList2 (original current default), Hozrim 0/1 and English 0/1. URL resolution
retains the original direct FileInfo contracts, including:

- Native archive audio/video: fixed GetMediaURL.aspx FileID and FileType audio/video.
- Original direct compatibility route: DownloadByFileID.aspx; HD video play versus video download.
- Original direct live audio/video: provider RTSP routes, with existing filename and RavID logic.
- Original replay audio/video: fixed provider MP3/live and MP4/live paths.
- The access-code path requires the exact selected code before a protected live URI is resolved;
  no credentials are logged/persisted by the native UI, no generic URL entry or browser is provided.
- Local media can come only from the owner app's exact legacy Music/Movies/KolHalashon roots.

**Important compatibility distinction:** original KhlMediaPlayer default (localMP=false)
uses the provider's older remote PhoneAppPlayer.aspx WebView; every original nonlocal
live/replay item enters that WebView regardless of the native preference. Server page code,
its full control inventory, authentication/token requirements, current redirect hosts,
and its actual stream compatibility are not provided by the APK. This candidate maps the
original statically visible native/direct resolver routes, not an uncontrolled WebView.
There is no claim that today's provider accepts every route, that protected replay works,
or that every server-only control has a native equivalent. The old WebView Activity/service
entry points are not present in the native manifest; the prior 2.53 release remains available
unchanged. The current direct routes use existing provider authorization semantics; if a
provider-supported protected/native route is unavailable the candidate must not bypass it.

Original manifest package, target SDK 28, signing identity expectation and storage roots
remain unchanged. Native multidex + platform UI require Android 5.0/API 21 rather than original
API 9; the TCL Flip 2 Android 11 is API 30. One normal Android FOREGROUND_SERVICE permission
supports user-initiated background audio (no new runtime permissions); legacy activity/receiver
entry points and obsolete service intent filter are removed, replaced with internal native
player/service and existing launcher. Compile platform Android 30, original resource-table
and manifest compile metadata retained. Exact source and unsigned output hashes are recorded
as QA evidence, not signed/publication authorization.

## Build and verification

```bash
bash 'mod kol haloshon/native/build-native.sh' exact-authorized-2.53.apk \
  android.jar /path/to/build-tools /path/to/new-work-dir
```

Existing 2.53 release is the immutable authorized input. Build guards verify its SHA/certificate,
isolated package-only app byte payload, manifest components and new class definitions. Stubs are
compile-only and are **not** included in classes2.dex. The existing manual CI workflow
`kol-halashon.yml` (input asset ID `965819222` selects the isolated native candidate job; the original package-only job remains intact) runs fake SOAP contract checks and installs only disposable-test-key
APKs onto a 240×320 Android 11 guest, blocks *all external guest IPv4/IPv6 egress before install*,
runs an independently compiled test-only instrumentation APK, and uses locally generated
silence/plain-color video. Fake metadata transport injection exists solely in the test runner;
the source app has no fixture mode or external address entry point. QA includes prior-version
bookmark/position/queue fixtures, native list navigation, theme changes, search, protected code
dialog, audio pause/seek/resume and video fullscreen/rotation, including a process restart.
The result exports an unsigned **review** candidate and proof with `release_ready:false`.

### Release gate (mandatory)

1. Complete all offline/native checks and fix any genuine regression.
2. Establish provider-supported native integration with documented/authorized fixture
   metadata and media, all public/required-code live/replay modes and both legacy/native
   archive audio/video paths; compare server-only feature inventory/control semantics,
   verify provider authorization rather than guessing or bypassing it.
3. On actual Flip 2 validate hardware keys, screen-off/flip audio, incoming/outgoing
   call interruption, storage/import/downloads, themes, rendering, seek, and rotation.
4. Until the actual provider compatibility requirement is met, **do not replace the Store
   release**, do not sign/publish the candidate as fully compatible; a limited testing binary
   is separate and only if the owner explicitly requests it.

## Historical temporary separate-package physical-test variant (2.54)
That earlier branch implemented the owner-authorized temporary Store test. Package and launcher label are
`com.shomer.kolh.debug` and `Kol Haloshon.debug`; version 2.54/254. The native class namespace is
unchanged. The resource package, legacy hard-coded private data paths and BuildConfig application
ID are isolated; the primary DEX is reassembled from exact baseline smali with only these identity
changes. Public downloads are isolated under Music/Movies/KolHalashon.debug. The existing 2.53 and
its personal data are not upgraded or modified. QA installs both packages side by side in a fenced
guest and verifies separate download paths. No general browser or provider behavior changes.
Synthetic QA alone cannot validate actual provider compatibility; release_ready remains false.


## Debug 2.55 physical-feedback changes
Seven owner handset screenshots showed category folder errors, live RTSP playback failure,
clipped player text and unavailable live replay. The original stable source has exact ordered
SOAP fields, legacy HLS alternative, GET-based catalog check and a persistent folder tree.
This build preserves those contracts, adds explicit stale-catalog fallback for exact folder
paths including legacy ParashatHashavuaDir and MoadeyShanaDir, fixes header provenance,
and provides HTTP streaming and RTSP selection. The remote service may still reject a request;
the cloud network returned 403 to live metadata requests and a Cloudflare challenge for catalog
metadata. No live media was retrieved, no challenge was bypassed, and physical provider parity
is not established. This remains temporary separated debug-only QA.

## Debug 2.56 physical-feedback changes
The previous four duplicated handset screenshots are byte-identical to 2.54 screenshots; the
four new 2.55 ones show a provider HTTP 500 for the Parasha category, an unnamed time-only
live record, live playback failure, and live archive error. This version keeps one video surface
and one MediaPlayer session across fullscreen/rotation; direct physical keys use matching
device/downTime and window ownership. Left/Right tap steps 25 seconds; hold previews an
accelerating bounded target and commits once on release, with no commit on cancellation.
Options/Back remain physical, Up toggles fullscreen, Down rotates, and the compact five-way
diamond is a visual guide rather than five focusable transport buttons. Live streams honestly
disable seeking. The player also offers the original provider's alternate live protocol after a
valid selection; no access code is bypassed and no arbitrary media URL/browser is added.

The exact Parasha/Moadim category names can fall back to their existing provider search operation
and exact bundled language catalog path. The acknowledged live archive metadata timeout is
extended to a bounded 45 seconds; time-only provider records are not presented as named shiurim.
The original APK's optional old audio list+WAV contract is preserved via an explicit selector.
Host diagnostics traverse actual metadata paths, compare ID and path requests, and count named
versus unnamed live records. No response payload, access code, media URL, or media is persisted or
played in QA. Native testing remains fenced in both IP families; release_ready remains false.

## Debug 2.57 physical-feedback changes

Minimal player: compact timeline and softkey bar only; one-time keypad guide; preserved direct controls and decoder continuity. Provider: explicit UTF-8 for SOAP and exact original native metadata resolver; verified real Hebrew topic and rabbi response counts, modern numeric archive replay IDs use file ID resolution, actual playback remains unverified on the cloud network due to provider challenge.

## Production 0.1.0

Owner-approved conversion of the exact 2.59 debug runtime. Production restores the stable package com.shomer.kolh, visible label Kol Haloshon, original primary DEX and resources unchanged, and normal Music/Movies/KolHalashon folders. Version name 0.1.0 and code 1 require uninstall of the previous higher-version stable APK before install; uninstall removes app-private state. QA uses a fresh offline AOSP emulator with the signed isolated 2.59 debug reference and verifies stable paths and debug sentinels. This does not establish physical or provider service playback.

### Production 0.1.1: legacy live-audio selector removal
The original legacy audio metadata operation returned HTTP 200 XML with zero
records in both title languages. The now/replay selectors use only current
audio and video lists. Both existing HTTP and legacy RTSP transport settings
remain available for live broadcasts. The redacted player Details diagnostic
reports live audio and video preparation failures without broadcast identifiers,
URLs, or access codes. No playback URL was changed: both current direct stream
paths remain unverified, and current authorized playback needs the provider's
supported resolver. The separate archive, offline playback, and download
features are preserved.

## Production 0.1.1: corrected live playback

The previous direct-live HTTP/RTSP routes are retired. Handset diagnostics from
the provider's original hosted player (2.63–2.65) confirmed that public current
broadcasts selected with the observed `~khlXXXX` alias shape use HTTPS HLS on
`streaming.kolhalashon.com`: video `/live/{id}/playlist.m3u8` and audio
`/LiveAudio/{id}/playlist.m3u8`, where the ID is the selected alias without the
leading tilde. The video segments were TS and the audio segments AAC. Both
hosted playback formats reached media ready state 4 without media errors.
This supersedes the earlier direct-live route description above.

The native player now uses these exact transport and case conventions, not
the failed port-1935 routes. Protected items retain the original admission
check and hosted route. Unsupported alias shapes and rejected native requests
can use the original dedicated hosted player; native failures expose that
fallback in Options. No generic URL entry is added. Archive and replay
resolver behavior is unchanged. The optional video quality preference is Low
by default, with Automatic and High; explicit variant selection is limited to
compatible independently playable same-stream variants from the provider's
master manifest, otherwise the platform uses adaptive selection. No browser
credentials, tokens or invented headers are used by native playback.

Offline Android testing uses generated synthetic HLS audio/video and does not
retrieve actual broadcasts. Native playback against the live provider and its
availability of independent bitrate variants still require handset acceptance.
