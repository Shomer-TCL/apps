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
