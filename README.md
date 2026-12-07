# SwapTune System Info

Rootless iOS package with a read-only PreferenceLoader panel and the
`swaptune-system-info` command. The panel is available under Settings >
SwapTune System Info. No respring, injected tweak, daemon, kernel memory
access, swap cleanup, or tuning is included in the package.

Theos target: iPhoneOS 16.5 SDK, arm64 and arm64e, iOS 15.0 minimum deployment target.
Build with `sh build.sh rootless` or download the `.deb` from GitHub Releases
after the `Build read-only Rootless deb` workflow on `system-info-deb` succeeds.
The package depends on `preferenceloader`.

The earlier CLI-only package ran on iPhone 14 Pro, iOS 16.5 (20F66).
That result does not verify the settings panel.

Historical research is archived locally and is not part of this build.
