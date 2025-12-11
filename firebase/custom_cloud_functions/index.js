const admin = require("firebase-admin/app");
admin.initializeApp();

const directionsAPIHTTP = require("./directions_a_p_i_h_t_t_p.js");
exports.directionsAPIHTTP = directionsAPIHTTP.directionsAPIHTTP;
