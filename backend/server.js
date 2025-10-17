const express = require("express");
const cors = require("cors");

const app = express();
const PORT = process.env.PORT || 3000;

// Middleware
app.use(cors());
app.use(express.json());

// Données fictives
const users = [
  { id: 1, name: "Alice Martin", email: "alice@example.com", role: "Admin" },
  { id: 2, name: "Bob Dupont", email: "bob@example.com", role: "User" },
  {
    id: 3,
    name: "Charlie Bernard",
    email: "charlie@example.com",
    role: "User",
  },
];

// Routes
app.get("/", (req, res) => {
  res.json({
    message: "Bienvenue sur l'API",
    endpoints: ["GET /api/health", "GET /api/users"],
  });
});

app.get("/api/health", (req, res) => {
  res.json({
    status: "OK",
    message: "Backend fonctionne !",
    timestamp: new Date().toISOString(),
  });
});

app.get("/api/users", (req, res) => {
  res.json({
    success: true,
    data: users,
  });
});

// Démarrage
app.listen(PORT, "0.0.0.0", () => {
  console.log(`✅ Backend démarré sur http://localhost:${PORT}`);
  console.log(`📡 Testez: http://localhost:${PORT}/api/health`);
});
