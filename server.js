require("dotenv").config();
const express = require("express");
const twilio = require("twilio");
const bodyParser = require("body-parser");
const cors = require("cors");

const app = express();
app.use(cors()); 
app.use(bodyParser.json());

const accountSid = process.env.TWILIO_SID;
const authToken = process.env.TWILIO_AUTH_TOKEN;
const twilioPhone = process.env.TWILIO_PHONE_NUMBER;

const client = new twilio(accountSid, authToken);

const otpStore = {}; // Temporary store (Resets if server restarts)

// ✅ Generate OTP and Send via Twilio
app.post('/send-otp', (req, res) => {
    const phone = req.body.phone;
    const otp = Math.floor(100000 + Math.random() * 900000); // 6-digit OTP
    otpStore[phone] = otp; // Store OTP for verification
    console.log(`✅ OTP Sent to ${phone}: ${otp}`);

    client.messages.create({
        body: `Your OTP is ${otp}`,
        from: twilioPhone,
        to: phone
    })
    .then(message => {
        console.log(`✅ Twilio Response: ${message.sid}`);
        res.json({ success: true, message: 'OTP sent successfully', otp });  // 🔥 Include OTP in response
    })
    .catch(error => {
        console.log(`❌ Twilio Error: ${error.message}`);
        res.json({ success: false, message: 'Failed to send OTP' });
    });
});

// ✅ Verify OTP
app.post('/verify-otp', (req, res) => {
    const { phone, otp } = req.body;
    
    if (otpStore[phone] && otpStore[phone] == otp) {
        res.json({ success: true, message: 'OTP Verified' });
    } else {
        res.json({ success: false, message: 'Invalid OTP!' });
    }
});

const PORT = 5000;
app.listen(PORT, () => console.log(`🚀 Server running on port ${PORT}`));

