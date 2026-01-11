from flask import Flask, jsonify

app = Flask(__name__)

@app.route('/')
def index():
    return jsonify({"message": "Deploy automatizado funcionando! 🚀", "status": "success"})

# O bloco abaixo só é usado local.
if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=True)