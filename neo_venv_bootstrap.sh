#!/data/data/com.termux/files/usr/bin/bash

# Colored logging
log() {
  echo -e "\033[1;32m[INFO]\033[0m $1"
}

error() {
  echo -e "\033[1;31m[ERROR]\033[0m $1"
}

# Update and install packages
log "Updating Termux..."
pkg update -y && pkg upgrade -y

log "Installing Python, Git, and SQLite..."
pkg install -y python git sqlite

log "Installing virtualenv..."
pip install --upgrade pip
pip install virtualenv

# Setup project directory
mkdir -p neo_project && cd neo_project

# Setup virtualenv
log "Creating virtual environment..."
virtualenv venv
source venv/bin/activate

log "Installing Flask..."
pip install flask

log "Scaffolding Flask app..."
cat <<EOF > app.py
from flask import Flask
import sqlite3

app = Flask(__name__)

@app.route("/")
def home():
    conn = sqlite3.connect('database.db')
    conn.execute("CREATE TABLE IF NOT EXISTS visits (id INTEGER PRIMARY KEY)")
    conn.execute("INSERT INTO visits DEFAULT VALUES")
    conn.commit()
    count = conn.execute("SELECT COUNT(*) FROM visits").fetchone()[0]
    conn.close()
    return f"Welcome! Visit count: {count}"

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000, debug=True)
EOF

log "Creating basic SQLite DB..."
sqlite3 database.db "CREATE TABLE IF NOT EXISTS visits (id INTEGER PRIMARY KEY);"

# Ngrok (you must have added your auth token separately)
log "Checking for ngrok..."
if [ ! -f "./ngrok" ]; then
  error "Ngrok not found. Download ngrok from https://ngrok.com/download and place in this directory."
else
  chmod +x ./ngrok
  log "Starting ngrok tunnel for port 5000..."
  ./ngrok http 5000 &
  sleep 3
  curl -s http://127.0.0.1:4040/api/tunnels | grep -o 'https://[0-9a-z]*\.ngrok.io'
fi

# Git integration
log "Initializing Git repo..."
git init
git config user.name "Jeremy"
git config user.email "you@example.com"

echo -e "__pycache__\nvenv\ndatabase.db" > .gitignore
git add .
git commit -m "Initial commit"

echo -n "Add a remote repo URL to push to? (leave blank to skip): "
read remote_url

if [ ! -z "$remote_url" ]; then
  git remote add origin "$remote_url"
  git push -u origin master
  log "Code pushed to $remote_url"
else
  log "Skipping Git push."
fi

log "🔥 Setup complete! Flask app running at: http://127.0.0.1:5000 or via ngrok"
