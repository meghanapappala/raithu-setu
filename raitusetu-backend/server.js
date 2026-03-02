const express = require("express");
const mongoose = require("mongoose");
const User = require("./models/User");

const app = express();
app.use(express.json());

// 🔗 MongoDB
mongoose
  .connect("mongodb://127.0.0.1:27017/raitusetu")
  .then(() => console.log("✅ MongoDB connected"))
  .catch((err) => console.error("❌ Mongo error", err));

// ================= REGISTER API =================
app.post("/register", async (req, res) => {
  try {
    console.log("📥 Incoming data:", req.body);

    const {
      role,
      fullName,
      phone,
      password,
      village,
      aadhaar,
      staffId,
      officeLocation,
    } = req.body;

    // 🔴 basic validation
    if (!role || !fullName || !phone || !password) {
      return res.status(400).json({
        success: false,
        message: "Required fields missing",
      });
    }

    const user = new User({
      role,
      fullName,
      phone,
      password,
      village,
      aadhaar,
      staffId,
      officeLocation,
    });

    await user.save();

    console.log("✅ User saved:", user);

    res.json({
      success: true,
      message: "User stored in MongoDB",
    });
  } catch (e) {
    console.error("❌ Save error:", e);
    res.status(500).json({
      success: false,
      error: e.message,
    });
  }
});

app.listen(3000, () => {
  console.log("🚀 Server running on http://localhost:3000");
});
