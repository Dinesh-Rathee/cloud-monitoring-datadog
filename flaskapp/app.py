from flask import Flask
app = Flask(__name__)

@app.route('/')
def home():
    return "Hello Datadog!"

@app.route('/slow')
def slow():
    import time
    time.sleep(1.2)
    return "This was slow"

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
