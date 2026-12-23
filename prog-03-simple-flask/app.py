from flask import Flask

app = Flask(__name__)


@app.route("/")
def home():
    return "Hello from Simple Flask Docker! (MCA262IA - Program 3)\n"


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
