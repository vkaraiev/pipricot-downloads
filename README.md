# Pipricot downloads

## Mac desktop

Download the ZIP, move **Pipricot.app** to Applications, and open it. Requires an Apple silicon Mac on macOS 14.4 or later. Existing desktop users can replace the app in Applications after quitting. Your workspace stays on the Mac. Choose **Pipricot → Check for Updates** or open **Settings → About**. When a signed update is ready, choose **Restart and update** or **Later**. It also installs the next time you quit. [Download Mac 0.1.10](https://github.com/vkaraiev/pipricot-downloads/releases/download/mac-arm64-v0.1.10/Pipricot-0.1.10-mac-arm64.zip)

## Android preview

Install the APK on Android 10 or later. If you already have the preview, install over it to keep your data. Open **Settings → About → Check for updates** to check immediately. Pipricot also checks while the workspace is open. Signed updates download on unmetered networks. Choose **Install update** or **Later** when a download is ready. Android may ask you to allow updates from Pipricot or confirm installation. [Download Android 0.5.11](https://github.com/vkaraiev/pipricot-downloads/releases/download/android-preview-v0.5.11/Pipricot-0.5.11-android-preview.apk)

## Pipricot for CachyOS

Install Pipricot on x86-64 CachyOS with the following command. It registers the Pipricot signing key and repository, then opens the normal system upgrade transaction. Review the transaction before confirming.

```bash
curl -fL https://raw.githubusercontent.com/vkaraiev/pipricot-downloads/main/install-cachyos.sh -o install-cachyos.sh && bash install-cachyos.sh
```

Open **Pipricot** from the application menu. Pipricot shows a notice when a new package is available. Open **Settings → About** to check or download the package. To install through the signed repository, run `sudo pacman -Syu`. If you installed the earlier Google Drive package, run the same command to enroll your current installation. Your workspace stays in your user data directory. After updating, restart the running workspace with `systemctl --user restart pipricot` when you are ready.

The repository database and packages are signed with the Pipricot Linux Releases key. Its fingerprint is `EE8C 0EC3 D3FB D872 73A7 AB89 1AC1 ECA1 C840 E9D1`. [Public signing key](pipricot-release.asc)
