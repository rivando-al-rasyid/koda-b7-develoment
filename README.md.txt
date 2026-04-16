1. User and Group Setup 
sudo useradd -m koda
sudo useradd -m dako
sudo groupadd devteam
sudo usermod -aG devteam koda
sudo usermod -aG devteam dako
sudo mkdir -p /srv/projectX

2. Initial Ownership & Permissions
sudo chown koda:devteam /srv/projectX
sudo chmod 750 /srv/projectX

3. File Level Security
chmod ug+x,o-x /srv/projectX/src/app.sh
chmod 600 /srv/projectX/data/input.txt
chmod 644 /srv/projectX/README.md

4. Create Structure (as user koda) 
sudo -u koda touch /srv/projectX/README.md
sudo -u koda mkdir -p /srv/projectX/src /srv/projectX/data
sudo -u koda touch /srv/projectX/src/app.sh
sudo -u koda touch /srv/projectX/data/input.txt

5. Fix app.sh (Symbolic Mode) 
sudo chmod ug+x,o-x /srv/projectX/src/app.sh

6. Protect Sensitive Data ---
sudo chmod 600 /srv/projectX/data/input.txt

7. & 8. Collaboration & Global Ownership ---
sudo chown -R koda:devteam /srv/projectX
sudo chmod -R g+rwX /srv/projectX/src

9. Prevent Accidental Deletion ---
sudo chmod +t /srv/projectX

10. Make Readme Read-Only (Numeric) ---
sudo chmod 644 /srv/projectX/README.md

11. Handover to Dako ---
sudo chown -R dako /srv/projectX
# Group remains devteam as per instruction 11.b.ii

Verification ---
ls -laR /srv/projectX