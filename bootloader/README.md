How to enable secureboot:
Step 1: Put laptop or desktop into "disabled (setup)", you can check via doas bootctl status
Step 2: doas sbctl create-keys
Step 3: run: doas sbctl enroll-keys --microsoft --firmware-builtin
(sbctl is already a system package)
Step 4: change to the UEFI option and reboot!
(If it errors out google why)
Step 5: Now once you're back, run: doas bootctl status, to see if it worked (it should)
