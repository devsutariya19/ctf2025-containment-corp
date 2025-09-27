from flask import Flask, request, render_template
import subprocess
from flask_limiter import Limiter
from flask_limiter.util import get_remote_address


app = Flask(__name__)

limiter = Limiter(
    key_func=get_remote_address,
    default_limits=["60 per minute"],
    app=app,
    storage_uri="memory://",
    # pass the app as a keyword argumen
)

@app.route("/", methods=["GET", "POST"])
@limiter.limit("60 per minute")
def index():
    output = ""
    domain = request.args.get("domain") or request.form.get("domain")
    if domain:
        try:
            command = ["ping", "-c", "1", domain]
            output = subprocess.getoutput(" ".join(command))
        except Exception as e:
            output = f"Error: {e}"
    return render_template("index.html", output=output)

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=8080, debug=False)
