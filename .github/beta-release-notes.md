# Cyanide {{VERSION}} Beta

**Beta warning:** This is an unsigned experimental build for research. Bugs can happen, including SpringBoard resprings, app crashes, freezes, and random reboots. Do not use it on a daily-driver phone.

## New in {{VERSION}}

- Added H13/A14 RemoteCall support for the iPhone 12 family from PR #2: runtime shared-region slide discovery, bounded ANE hold-flush for long RemoteCall sessions, and a fast-path slide check to avoid watchdog timeouts.
- Improved the old bulk-session message: if you upgrade from 2.0.19 and see it, reboot the iPhone once so the old session marker clears.

- Reverted the 2.0.19 full merge back to the 2.0.18 code base.
- Turned every toggle back on. Removed the iOS 27 availability gate and the SpringBoard Tools auto-off migration.
- Kept iOS 27 device support: the 1502-row profile table (87 devices, including iPhone 14 / 14 Plus on 27.0.1) and the native A13/A14/A15/A17/A18 carriers.
- Fixed the `launchd proc=0` lookup failure that blocked the helper and Dynamic Stage path. Process-list links now use decoded pointers, and 39-bit iOS 27 kernels use the correct process-name offset.
- Added selected working fixes without the full merge: Gravity overlay cleanup with a 15-second lookup cap, Duo main-thread targeting, RemoteCall string bounds checks, and Home Screen layout, icon preload, and Double Tap refits.

## Build details

- Version: {{VERSION}}
- Build: {{BUILD}}
- Type: unsigned IPA (`arm64e`)
- Install: sideload with Feather, Sideloadly, or AltStore
- Supported: iOS/iPadOS 17.0–18.7.1, 26.0–26.0.1, and selected iOS 27 builds listed in the README

## Notes

- This build has not been tested on every device and iOS 27 build.
- Please report bugs with a full Cyanide diagnostic log.
