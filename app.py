from flask import Flask, jsonify
from flask_cors import CORS

import psycopg

app = Flask(__name__)
CORS(app)

conn = psycopg.connect(
    dbname="global_trust_bank",
    user="postgres",
    password="your_password",
    host="localhost",
    port="5432"
)

@app.route("/account/<int:account_no>")
def get_account(account_no):

    cur = conn.cursor()

    cur.execute("""
        SELECT customer_name,
               account_type,
               balance,
               branch_code
        FROM account
        WHERE account_no = %s
    """, (account_no,))

    row = cur.fetchone()

    if row is None:
        return jsonify({"message": "Account not found"}), 404

    return jsonify({
        "customer_name": row[0],
        "account_type": row[1],
        "balance": float(row[2]),
        "branch_code": row[3]
    })

if __name__ == "__main__":
    app.run(debug=True)
