import logging
from pyrogram import Client
import asyncio

# Enable logging to see detailed information
logging.basicConfig(level=logging.DEBUG)

async def send_message(username, message):
    app = Client("my_account")
    async with app:
        await app.send_message(username, message)

# Use asyncio.run to ensure the correct event loop is used
asyncio.run(send_message("replacewithyour", "Hello from Pyrogram!"))
