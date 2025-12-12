from flask import Flask
import os

# Create the Flask app
app = Flask(__name__)

# Define a route
@app.route("/")
def home():
    user_name=os.getenv("USER_NAME")
    return f"Hello, this is {user_name} from Python app!"

# Run the app
if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5001)