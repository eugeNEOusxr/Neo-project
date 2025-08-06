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
