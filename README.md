# Shomer apps — keypad accessibility work

Android keypad compatibility work for the TCL Flip 2 (Android 11, 240 × 320). GitHub Actions are used for isolated build and verification. Each app is reviewed and maintained in its own folder. The third-party apps retain their original attribution; permission to distribute modified binaries must be established separately.

## Acceptance
- Physical D-pad and OK/Back navigation without touch, mouse, or accessibility overlays.
- Clear, visible focus, logical order, stable return focus and no focus traps.
- No change to existing account, billing or media-access requirements.
- No arbitrary URL or browser surface added.
- Verify the intended package identity, supported SDK, install/launch, and keypad flows in an Android 11 emulator before release; physical Flip 2 behavior is a separate acceptance step.
- No production keys or credentials in this repository. Third-party source and binaries are not included unless their redistribution is authorized.
