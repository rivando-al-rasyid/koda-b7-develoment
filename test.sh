#!/bin/bash

# --- 1. User and Group Setup ---
sudo useradd -m koda
sudo useradd -m dako
sudo groupadd devteam
sudo usermod -aG devteam koda
sudo usermod -aG devteam dako
sudo mkdir -p /srv/projectX

# --- 2. Initial Ownership ---
sudo chown koda:devteam /srv/projectX

# --- 3. Restricting Access (Task 3: Numeric/Absolute Mode) ---
# Owner: full (7), Group: r-x (5), Others: none (0)
sudo chmod 750 /srv/projectX

# --- 4. Create Structure (as user koda) ---
sudo -u koda touch /srv/projectX/README.md
sudo -u koda mkdir -p /srv/projectX/src /srv/projectX/data
sudo -u koda touch /srv/projectX/src/app.sh
sudo -u koda touch /srv/projectX/data/input.txt

# --- 5. Fix app.sh (Symbolic Mode) ---
sudo chmod ug+x,o-x /srv/projectX/src/app.sh

# --- 6. Protect Sensitive Data ---
sudo chmod 600 /srv/projectX/data/input.txt

# --- 7. & 8. Group Collaboration & Ownership Cleanup ---
# Ensure ownership is correct across all new files first
sudo chown -R koda:devteam /srv/projectX
# Task 7: Allow group to read/write/access src recursively
sudo chmod -R g+rwX /srv/projectX/src

# --- 9. Prevent Accidental Deletion ---
# Using the Sticky Bit on the main project directory
sudo chmod +t /srv/projectX

# --- 10. Make Readme Read-Only (Numeric Mode) ---
# Readable by everyone (444), but writable only by owner (+200) = 644
sudo chmod 644 /srv/projectX/README.md

# --- 11. Handover to Dako ---
# Transfer owner to dako, keep group as devteam
sudo chown -R dako:devteam /srv/projectX

# --- Verification ---
echo "--- Final Permissions Check ---"
ls -laR /srv/projectX
