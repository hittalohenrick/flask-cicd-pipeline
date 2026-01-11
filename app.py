from flask import Flask, jsonify

app = Flask(__name__)

@app.route('/')
def index():
    return jsonify({"message": "Automated deployment working! 🚀", "status": "success"})

# The block below is only used locally.
if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=True)