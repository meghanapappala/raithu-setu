const mongoose = require("mongoose");

const UserSchema = new mongoose.Schema(
  {
    role: { type: String, required: true }, // farmer / staff

    fullName: { type: String, required: true },
    phone: { type: String, required: true },

    // Farmer only
    village: String,
    aadhaar: String,

    // Staff only
    staffId: String,
    officeLocation: String,

    password: { type: String, required: true },
  },
  { timestamps: true }
);

module.exports = mongoose.model("User", UserSchema);
