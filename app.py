
from flask import Flask

app = Flask(__name__)


@app.route("/")
def home():
    return """
    <h1>Welcome to my Flask Docker Project!</h1>
    <p>My Flask application is running successfully.</p>
    <p>Built by Faith</p>
    """


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
