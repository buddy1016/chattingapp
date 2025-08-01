from flask import Flask, request, jsonify
import asyncio
from telegram_sender import send_message  # Ensure this function exists and works properly

app = Flask(__name__)

@app.route('/send_message', methods=['POST'])
async def send_telegram_message():
    try:
        data = request.json  # Use JSON instead of form-data
        user = data.get('user')
        message = data.get('message')

        if not user or not message:
            return jsonify({"error": "Missing 'user' or 'message'"}), 400

        loop = asyncio.get_event_loop()
        loop.create_task(send_message(user, message))  # ✅ Run async task in the background

        return jsonify({"status": "Message sending initiated"}), 200

    except Exception as e:
        return jsonify({"error": str(e)}), 500

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=True)
