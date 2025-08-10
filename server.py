from flask import Flask, request, jsonify, render_template
import subprocess

app = Flask(__name__)

@app.route("/")
def index():
    return render_template("index.html")

@app.route("/eval", methods=["POST"])
def eval_expr():
    data = request.get_json()
    expr = data.get("expr", "").strip()

    if not expr:
        return jsonify({"error": "No expression provided"}), 400

    try:
        result = subprocess.check_output(["./marina", expr], text=True).strip()
        return jsonify({"result": result})
    except subprocess.CalledProcessError as e:
        return jsonify({"result": e.output.strip(), "error": str(e)})
    except Exception as e:
        return jsonify({"error": str(e)}), 500

if __name__ == "__main__":
    import os
    port = int(os.environ.get("PORT", 8080))
    app.run(host="0.0.0.0", port=8080)
