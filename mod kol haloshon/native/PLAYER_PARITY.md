# Player parity audit, exact 2.53 original vs native debug

This review compares the authorized, exact 2.53 APK (expected SHA256
`1a95cf2a48667d5a1c4e39b61fa41ffabe84362d027d380a3ce4d2f426b1b3fd`)
decoded smali against the integrated debug baseline
`92f2fa4ab139f54f5df5d61b8b5fac7bf3024c47`. It does not retrieve any
remote media, restore an embedded browser, expand app permissions, or
change provider authorization. All tests use synthetic local files and
instrumented/mock metadata.

| Original executable contract | Native counterpart and finding |
| --- | --- |
| `KhlMediaPlayer.PlayPause`, `onPrepared`, `onCompletion`, `FinishPlayback`; `BackgroundMusic.continuePlayer/pausePlayer` | Service-owned decoder, same-session native play/pause, safe preload, completion and explicit replay. Fix: completion had published a seekable snapshot before releasing decoder, and rapid replay could read an old asynchronously persisted position. Snapshot now reflects release; process cache and shared serial disk queue preserve latest progress and zero on completion. |
| `KhlMediaPlayer.JumpBackward` subtracts 25,000 ms, `liveJumpToNewPosition`, `onProgressChanged`, `onStartTrackingTouch`, `onStopTrackingTouch`, `GetTimeAsString` | Direct 25-second left/right keypad seek, accelerated held seek preview and one final precise seek, elapsed/total bar, optional exact go-to-time. Original direct touch seek had been lost when using a ProgressBar: restored nonfocusable compact SeekBar with touch tracking/cancel, without adding persistent hints. True live has no fictitious finite seek; archive replay remains seekable when decoder reports duration. |
| `KhlMediaPlayer.onConfigurationChanged`, retained activity state | Native video surface and decoder stay stable on fullscreen/orientation. Stale earlier surface tokens can no longer replace a newer surface. Genuine detach retains safe timeline and resumes only if permitted. Compact video remains full-width with no permanent keypad hint cluster; instructions are displayed once at app opening and repeatable from Settings. |
| `KhlMediaPlayer.onPause/onResume` switches ordinary background audio to/from `BackgroundMusic` and avoids background video; `BackgroundMusic.onDestroy` stops/releases decoder | Native single service avoids duplicate decoder handoff and keeps audio through Home/screen transitions. Video pauses on activity stop without rebuilding on layout changes. Explicit Back/Stop saves and releases, preserving original behavior. Volume stream is now explicitly music rather than the phone's default ring stream. |
| `IncomingCallInterceptor` and `BackgroundMusic` phone listener | Existing original READ_PHONE_STATE only, no new permission/prompt or externally callable receiver; system audio focus remains available if permission denied. Corrected call-state handling: duplicate RINGING does not erase resume intent; even a call arriving during asynchronous prepare blocks playback; OFFHOOK cancels automatic resume until explicit user action; state retained while changing selection. |
| Original service has no session-aware native notification controls | Existing native foreground session notification is a UX extension. Fix: stale notification actions formerly targeted whatever happened to be current; now actions bind unique session identity and old action cannot stop/pause new selection. Duplicate same-session starts update notification state. |
| `DisplaySvcError`, original native error dialogs and exit/replay | Native status and Retry/Replay key stays available; fixed terminal service removal dead-end, restarting only the same already-authorized selection on explicit user action. Safe failure categories (timed out, connection, unsupported/malformed media, decoder, unavailable) and actual buffering state replace misleading generic playing status without disclosing provider URLs/codes. |
| `searchInRecentFiles`, `UpdatePositionResults`: `m_SourceFileName` key, local display-name fallback, serialized `RecentFileItem`, original finish-near-end reset to zero | Existing legacy serialization classes/file names are unchanged; exact basename key and display fallback retained, 10s near-end reset retained, old cache age/pruning retained. Shared write queue orders saves across service recreation; bounded in-memory map closes immediate reentry races, no key/source or progress network upload. Key collision behavior for identical legacy basenames is inherited; production/debug download identities deliberately isolated. |
| `LocalFilesBrowser` `onItemClickFunc` local file name, parent folder name + title, direct play path; delete file/folder; `Downloader` system/direct download paths | Existing native download/local browse corresponds to the original fields and functionality. Selection is verified under debug app-owned Music/Movies directories, canonical-path checks enforce confinement and prevent traversal; original stable directory untouched. System queue/direct download fallback and cancellation preserved. Provider request construction and metadata are separately audited, not modified in this player change. |
| Original legacy remote WebView player URLs, `stopWebViewPlayback`/JavaScript position callback, live code entry and album routes | No remote general browser reinstated. Access is checked in the native provider/Home flow before the internal PlayerActivity, native URL allowlisting retained. Old WebView route is not a native equivalent; service/provider diagnostics do not prove real remote media playback. The separately assigned provider parity audit owns exact resolver metadata/wire compatibility. |
| Original manifest `KhlMediaPlayer`, `BackgroundMusic`, old receivers, original permissions | Binary patch preserves original permissions plus existing necessary FOREGROUND_SERVICE, with internal-only player/service and launcher activity, removes dead legacy receiver/activities. No manifest/permission/signature/key change in this parity fix. Original primary DEX/resource/content/catalog identity checks remain. |

## Verification

App and instrumentation Java compile against the exact retained Android
11 platform SDK using local ECJ; no errors. Diff whitespace verified.
The combined CI run must execute the existing full native journey, including
portrait/landscape/fullscreen, same decoder/session/timeline, short and held
seek and cancellation, legacy progress/queue, exact archive metadata mock,
and the additional synthetic touch seek, stale notification, duplicate
ring/offhook, explicit retry after terminal service disappears, completion
replay and permission/path isolation checks. No real call or live media
is fetched. Emulator/native tests not run by this audit itself: parent will
dispatch the one integrated exact build. Physical handset playback remains
an acceptance gate and no production promotion is requested.

## Debug 2.58 follow-up

The hardware feedback reported an empty bottom system navigation strip and slow initial video buffering. Keep the actual app softkeys and status/time bar; hide only the system navigation region using sticky immersive navigation throughout the native activity screens, restore it on focus/rotation, and preserve the full-screen status-bar distinction. Playback URL resolution now has a separate idle-expiring worker so catalog/list work cannot occupy it; the small provider resolver response has a 60-second read allowance. The previous 25-second app preparation watchdog now allows 150 seconds for remote video and 90 seconds for remote audio; local stays 25 seconds. Successful prepare immediately starts playback, cancels the watchdog, and retains the existing session policy. Remote seeks have a 30-second fallback instead of 3 seconds. The Android decoder and provider can still independently report network/format errors. No provider routing, authorization, codec, stream quality or external music/media test changes.

## Debug 2.59 TCL-specific softkey fix

Owner screenshot 240×320 showed an opaque gray bottom strip covering *all* app softkeys on Home despite the 2.58 navigation inset fix. Exact Shomer Phone TclMenuBar implementation identifies the vendor DecorView MenuBar (feature 15, id 0x01020062, android.widget.MenuBar), which reports no navigation inset. Port that established narrow guard: request feature before content, invoke the existing Activity.removeMenuBar if present, and hide exact vendor-class-shaped views after setContentView and on subsequent layouts, preserving ordinary app softkey views and status bar. Transparent navigation-color fallback. AOSP cannot reproduce the vendor's actual class; test a vendor-shaped synthetic overlay added to the real activity hierarchy and verify normal controls are retained. Physical Flip 2 confirmation remains necessary.

## Production 0.1.2

Production preserves com.shomer.kolh, KolHalashon storage roots, legacy assets/catalog and data. Latest verified native Home/search/library/player features, exact eligible original hosted replay flags and timestamp return retained. No test diagnostics or route/quality settings. Automatic chipset policy caps verified Flip2 at 720p30, checks actual known dimensions/profile/frame rate against hardware decoders, and applies runtime admission to both native and hosted video. Unknown metadata is not treated as unsupported. Explicit unsupported recorded download uses authorized provider route, HEAD-only type/size admission, storage check, confirmation, existing DownloadManager; no automatic retries, no new permissions. Exact signed 0.1.1 upgrade seeded before installation. Actual provider playback remains device validation.
