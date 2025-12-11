const functions = require("firebase-functions");
const axios = require("axios");

// Do NOT initialize admin

exports.directionsAPIHTTP = functions.https.onRequest(async (req, res) => {
  try {
    // CORS
    res.set("Access-Control-Allow-Origin", "*");
    res.set("Access-Control-Allow-Headers", "Content-Type");
    res.set("Access-Control-Allow-Methods", "GET, POST");
    if (req.method === "OPTIONS") return res.status(204).send("");

    // GET or POST parameters
    const origin = req.method === "GET" ? req.query.origin : req.body.origin;
    const destination =
      req.method === "GET" ? req.query.destination : req.body.destination;

    const key = "AIzaSyCgf3bWHbLexF1RKB_bkb9dWVR1gkFdbQM"; // Your Google API key
    const mode = "driving";

    if (!origin || !destination) {
      return res.status(400).json({ error: "Missing origin or destination." });
    }

    const url = `https://maps.googleapis.com/maps/api/directions/json`;

    const response = await axios.get(url, {
      params: { origin, destination, mode, key },
    });

    const data = response.data;

    if (data.status !== "OK") {
      return res.status(400).json({
        error: `Google Directions API error: ${data.status}`,
      });
    }

    const encodedPolyline = data.routes[0]?.overview_polyline?.points;

    if (!encodedPolyline) {
      return res.status(400).json({
        error: "No encoded polyline found.",
      });
    }

    // Return ONLY the encoded polyline
    return res.json({
      encodedPolyline: encodedPolyline,
    });
  } catch (err) {
    console.error("directionsAPIHTTP error:", err);
    return res.status(500).json({
      error: err.message || "Internal server error",
    });
  }
});
