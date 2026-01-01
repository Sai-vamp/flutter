from flask import Flask, request, jsonify
from flask_cors import CORS
import gspread
from oauth2client.service_account import ServiceAccountCredentials

app = Flask(__name__)
CORS(app)

users = []   # demo purpose

# ---------- GOOGLE SHEET ----------
scope = ["https://spreadsheets.google.com/feeds",
         "https://www.googleapis.com/auth/drive"]
creds = ServiceAccountCredentials.from_json_keyfile_name(
    "credentials.json", scope)
client = gspread.authorize(creds)
sheet = client.open_by_key(
    "1RIU1QX1Txx2tS7_CRr178dY1vdLT52YKjF4CxWCXBgc").sheet1

# ---------- HOME ----------
@app.route("/")
def home():
    return "Flask Backend is Running Successfully ✅"

# ---------- SIGNUP ----------
@app.route("/signup", methods=["POST"])
def signup():
    users.append(request.json)
    return jsonify({"status": "signup success"})

# ---------- LOGIN ----------
@app.route("/login", methods=["POST"])
def login():
    data = request.json
    for u in users:
        if u["email"] == data["email"] and u["password"] == data["password"]:
            return jsonify({"status": "login success"})
    return jsonify({"status": "failed"}), 401

# ---------- FAKE DATA DETECTION ----------
@app.route("/submit", methods=["POST"])
def submit():
    data = request.json
    time = data["time"]

    result = "Genuine" if time >= 2 else "Fake"

    sheet.append_row([
        data["name"],
        time,
        result
    ])

    return jsonify({"result": result})

if __name__ == "__main__":
    app.run(debug=True)
