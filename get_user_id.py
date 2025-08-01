from telethon.sync import TelegramClient

api_id = "replacewithyour"  
api_hash ="replacewithyour"

with TelegramClient('session_name', api_id, api_hash) as client:
    user = client.get_entity('replace')  # Use actual username
    print(f"User ID: {user.id}")  # This should print a number
