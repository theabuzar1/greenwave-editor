# Signing key recovery (encrypted)

keystore/*.gpg are GPG (AES) encrypted backups of the Android signing keystore and
its password (key created 2026-12-04 after the earlier key was lost; 0.3.2+ is
signed with this one, so 0.3.x users must uninstall + reinstall once).

The GPG passphrase is NOT in this repo. It is in the owner's password vault under
"GreenWave keystore backup passphrase". Recover: gpg -d gw.jks.gpg > gw.jks, then
sign with apksigner using alias gw (PKCS12: key password = store password in ks.pw).
