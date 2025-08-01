from telethon.sync import TelegramClient

api_id = "replacewithyour" 
api_hash = "replacewithyour"

with TelegramClient('session_name', api_id, api_hash) as client:
    dialogs = client.get_dialogs()
    for chat in dialogs:
        print(f"Chat Name: {chat.name}, ID: {chat.id}, Can Write: {chat.is_user or chat.is_group}")
