# Setup

Fresh install from the NixOS installer ISO (this nukes the target disks):

```
sudo nix --extra-experimental-features "nix-command flakes" run github:nix-community/disko/latest -- \
  --mode destroy,format,mount --flake 'github:krugerist/nixos-config#host' &&
sudo nixos-install --flake 'github:krugerist/nixos-config#host'
```

# TPM bullshit

run these when the auto disk unlock stops working:

1. Forget the old policy
   `sudo /run/current-system/systemd/lib/systemd/systemd-pcrlock remove-policy`
2. Reboot
3. Re enroll the TPM keyslot
   `sudo systemd-cryptenroll --wipe-slot=tpm2 --tpm2-device=auto --tpm2-pcrlock=/var/lib/systemd/pcrlock.json /dev/nvme0n1p2`
4. Reboot
