#!/usr/bin/env python3
import os
import subprocess
import sys

home = os.path.expanduser("~")
ssh_dir = os.path.join(home, ".ssh")
key_file = os.path.join(ssh_dir, "id_ed25519")

# Create SSH dir
os.makedirs(ssh_dir, exist_ok=True)

if os.path.exists(key_file):
    print(f"✗ Key already exists at {key_file}")
    sys.exit(0)

print("Generating SSH key (ed25519)...")

try:
    result = subprocess.run([
        "ssh-keygen",
        "-t", "ed25519",
        "-C", "marius@github",
        "-f", key_file,
        "-q",
        "-N", ""  # Empty passphrase
    ], capture_output=True, text=True)
    
    if result.returncode != 0:
        print(f"✗ Error: {result.stderr}")
        sys.exit(1)
    
    print("✓ SSH key generated successfully!")
    print()
    print("Public key content (copy this to GitHub):")
    print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")
    
    with open(f"{key_file}.pub", "r") as f:
        print(f.read())
    
    print("━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━")
    print()
    print("Next steps:")
    print("1. Go to https://github.com/settings/ssh")
    print("2. Click 'New SSH key'")
    print("3. Paste the key above")
    print("4. Give it a title (e.g., 'Helm Workspace')")
    print("5. Click 'Add SSH key'")
    print()
    print("Then configure Git:")
    print("  git config --global user.name 'Marius'")
    print("  git config --global user.email 'marius@example.com'")
    print("  git remote set-url origin git@github.com:YOUR-USERNAME/YOUR-REPO.git")
    
except Exception as e:
    print(f"✗ Error: {e}")
    sys.exit(1)
