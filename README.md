# Pipricot for CachyOS

Install Pipricot on x86-64 CachyOS with the following command. It registers the Pipricot signing key and repository, then opens the normal system upgrade transaction. Review the transaction before confirming.

```bash
curl -fL https://raw.githubusercontent.com/vkaraiev/pipricot-downloads/main/install-cachyos.sh -o install-cachyos.sh && bash install-cachyos.sh
```

Open **Pipricot** from the application menu. Future versions arrive with regular CachyOS updates. If you installed the earlier Google Drive package, run the same command to enroll your current installation. Your workspace stays in your user data directory. After updating, restart the running workspace with `systemctl --user restart pipricot` when you are ready.

The repository database and packages are signed with the Pipricot Linux Releases key. Its fingerprint is `EE8C 0EC3 D3FB D872 73A7 AB89 1AC1 ECA1 C840 E9D1`. [Public signing key](pipricot-release.asc)
