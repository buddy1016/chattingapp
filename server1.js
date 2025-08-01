const WebSocket = require("ws");
const express = require("express");
const axios = require("axios");

const app = express();
const server = require("http").createServer(app);
const wss = new WebSocket.Server({ server });

const PYTHON_SERVER_URL = "replacewithyour"; 

wss.on("connection", (ws) => {
    console.log("Client connected");
    ws.on("message", async (data) => {
        const { user, message } = JSON.parse(data);
        console.log(`Message received: ${message}`);

        try {
            await axios.post(PYTHON_SERVER_URL, { user, message });
            console.log("Message sent to Telegram!");
        } catch (error) {
            console.error("Error sending message:", error);
        }

        wss.clients.forEach((client) => {
            if (client !== ws && client.readyState === WebSocket.OPEN) {
                client.send(JSON.stringify({ user, message }));
            }
        });
    });
    ws.on("close", () => {
        console.log("Client disconnected");
    });
});
server.listen(8080, () => {
    console.log("WebSocket Server running on ws://localhost:8080");
});
