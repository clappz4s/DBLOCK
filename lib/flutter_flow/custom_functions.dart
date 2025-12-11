import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/auth/firebase_auth/auth_util.dart';

double calculateDeliveryTimeInMinutes(
  LatLng userLocation,
  LatLng businessLocation,
  double prepTime,
  double avgSpeedKmPerHour,
) {
  // Haversine formula to calculate distance in km
  const R = 6378.137; // Earth radius in km
  final dLat =
      _degreesToRadians(businessLocation.latitude - userLocation.latitude);
  final dLng =
      _degreesToRadians(businessLocation.longitude - userLocation.longitude);

  final a = math.sin(dLat / 2) * math.sin(dLat / 2) +
      math.cos(_degreesToRadians(userLocation.latitude)) *
          math.cos(_degreesToRadians(businessLocation.latitude)) *
          math.sin(dLng / 2) *
          math.sin(dLng / 2);

  final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
  final distanceKm = R * c;

  // Convert distance to minutes based on average speed
  final travelTime = (distanceKm / avgSpeedKmPerHour) * 60;

  // Total estimated delivery time
  return prepTime + travelTime;
}

// Helper function to convert degrees to radians
double _degreesToRadians(double degrees) {
  return degrees * math.pi / 180;
}

bool showScroll(
  double scrollPosition,
  double scrollThreshold,
) {
  // get boolean to find when page screen is scrolled with parameter changed
  if (scrollPosition > scrollThreshold) {
    return true;
  } else {
    return false;
  }
}

double negativePrice(double price) {
  // generate -ve price
  return price * -1;
}

double calculateTotalPrice(
  double finalPrice,
  int quantity,
) {
  //
  return finalPrice * quantity;
}

double? calculateSubtotal(
  List<CartRecord> cartItems,
  DocumentReference restaurantRef,
) {
  double subtotal = 0.0;

  for (final item in cartItems) {
    if (item.restaurantRef?.id == restaurantRef.id) {
      subtotal += item.finalPrice ?? 0.0;
    }
  }

  return subtotal;
}

double? calculateMartSubtotal(
  List<CartRecord> cartItems,
  DocumentReference martRef,
) {
  double subtotal = 0.0;

  for (final item in cartItems) {
    if (item.martRef?.id == martRef.id) {
      subtotal += item.finalPrice ?? 0.0;
    }
  }

  return subtotal;
}

List<String>? groupCartByRestaurant(CartRecord? cartItems) {
  List<String>? newCustomFunction(List<CartRecord>? cartItems) {
    if (cartItems == null || cartItems.isEmpty) return [];

    final uniqueRefs = <String>{};

    for (final item in cartItems) {
      final ref = item.restaurantRef;
      if (ref != null) {
        uniqueRefs.add(ref.id);
      }
    }

    return uniqueRefs.toList();
  }
}

double? calculateSubtotalMart(
  List<CartRecord> cartItems,
  DocumentReference martRef,
) {
  double subtotal = 0.0;

  for (final item in cartItems) {
    if (item.martRef?.id == martRef.id) {
      subtotal += item.finalPrice ?? 0.0;
    }
  }

  return subtotal;
}

String? formatLatLng(LatLng latLng) {
  return '${latLng.latitude}, ${latLng.longitude}';
}

/// Takes two doubles (lat and lng) and returns a Flutter LatLng object
/// (compatible with FlutterFlow).
LatLng latAndLngToLatLngVariableFormatConverterFlutterflow(
  double lat,
  double lng,
) {
  return LatLng(lat, lng);
}

double calculateDeliveryFee(
  LatLng userLocation,
  LatLng businessLocation,
  double baseFee,
  double perKmFee,
) {
  // delivery fee calculator reutns double, input user location, businesslocation in latlng, basefee in double and perkm fee double
// Calculate the distance in kilometers using the Haversine formula
  const double earthRadius = 6378.137; // Earth's radius in kilometers
  double latDistance =
      (businessLocation.latitude - userLocation.latitude) * (math.pi / 180);
  double lngDistance =
      (businessLocation.longitude - userLocation.longitude) * (math.pi / 180);

  double a = math.sin(latDistance / 2) * math.sin(latDistance / 2) +
      math.cos(userLocation.latitude * (math.pi / 180)) *
          math.cos(businessLocation.latitude * (math.pi / 180)) *
          math.sin(lngDistance / 2) *
          math.sin(lngDistance / 2);

  double c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
  double distance = earthRadius * c; // Distance in kilometers

  // Calculate the total delivery fee
  double deliveryFee = baseFee + (distance * perKmFee);
  return deliveryFee;
}

double calculateRestaurantSmallOrderFee(
  double restaurantSubtotal,
  double smallOrderThreshold,
  double fee,
) {
  // return small order fee if restaurant subtotal is below small order threshold
  if (restaurantSubtotal < smallOrderThreshold) {
    return fee;
  }
  return 0.0;
}

double calculateMartSmallOrderFee(
  double martSubtotal,
  double smallOrderThreshold,
  double fee,
) {
  // return small order fee if restaurant subtotal is below small order threshold
  if (martSubtotal < smallOrderThreshold) {
    return fee;
  }
  return 0.0;
}

double calculateRestaurantServiceFee(
  double restaurantCartSubtotal,
  double minimumFee,
  double maximumFee,
  int percentage,
) {
  // return service fee which is a certain percenatge of the subotal where there is a minimum and maximum
  double serviceFee = restaurantCartSubtotal * (percentage / 100);
  if (serviceFee < minimumFee) {
    return minimumFee;
  } else if (serviceFee > maximumFee) {
    return maximumFee;
  }
  return serviceFee;
}

double calculateMartServiceFee(
  double martCartSubtotal,
  double minimumFee,
  double maximumFee,
  int percentage,
) {
  // return service fee which is a certain percenatge of the subotal where there is a minimum and maximum
  double serviceFee = martCartSubtotal * (percentage / 100);
  if (serviceFee < minimumFee) {
    return minimumFee;
  } else if (serviceFee > maximumFee) {
    return maximumFee;
  }
  return serviceFee;
}

double calculateTotalServiceFee(
  double smallOrderFee,
  double serviceFee,
) {
  // return total of the sum of small orderFee and ServiceFee
  return smallOrderFee + serviceFee;
}

double calculateOrderTotal(
  double subtotal,
  double deliveryFee,
  double totalServiceFee,
  double totalSmallOrderFee,
) {
  return subtotal + deliveryFee + totalServiceFee + totalSmallOrderFee;
}

double restaurantComissionCalculator(
  int comissionFeePercentage,
  double minimumComissionFee,
  double restaurantCartSubtotal,
) {
  // retun the comission fee double as a percentage of the restaurant cart subtotal with a minimum comission fee
  double commissionFee =
      (comissionFeePercentage / 100) * restaurantCartSubtotal;
  return commissionFee < minimumComissionFee
      ? minimumComissionFee
      : commissionFee;
}

double martComissionCalculator(
  int comissionFeePercentage,
  double minimumComissionFee,
  double martCartSubtotal,
) {
  // retun the comission fee double as a percentage of the restaurant cart subtotal with a minimum comission fee
  double commissionFee = (comissionFeePercentage / 100) * martCartSubtotal;
  return commissionFee < minimumComissionFee
      ? minimumComissionFee
      : commissionFee;
}

double amountPayedToRestaurant(
  double restaurantCartSubtotal,
  double restaurantComissionAmount,
) {
  // return difference between restaurantCartSubtotal by restaurantComissionAmount
  final amount = restaurantCartSubtotal - restaurantComissionAmount;
  return amount < 0 ? 0 : amount;
}

double amountPayedToMart(
  double martCartSubtotal,
  double martComissionAmount,
) {
  // return difference between restaurantCartSubtotal by restaurantComissionAmount
  //
  final amount = martCartSubtotal - martComissionAmount;
  return amount < 0 ? 0 : amount;
}

double calculateDeliveryComission(
  double deliveryFee,
  int deliveryComissionPercentage,
) {
  // return the deliveryComissionPercentage percentage of deliveryFee
  return deliveryFee * (deliveryComissionPercentage / 100);
}

double amountPayedToDriver(
  double deliveryFee,
  double deliveryComissionAmount,
) {
  // return deliveryFee subtracted by deliveryComissionAmount
  return deliveryFee - deliveryComissionAmount;
}

DocumentReference martRefFromPath(String path) {
  return FirebaseFirestore.instance.doc(path);
}

String generateFourDigitCode() {
  final random = math.Random();
  final number = random.nextInt(10000); // 0 to 9999
  return number.toString().padLeft(4, '0');
}

double stringToDouble(String str) {
  return double.tryParse(str) ?? 0.0;
}

String generateOrderCodee() {
  const String chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  final random = math.Random();
  String code = '';
  for (int i = 0; i < 5; i++) {
    code += chars[random.nextInt(chars.length)];
  }

  return code;
}

double calculatePercentageOfSubtotal(
  double subtotal,
  int percentage,
) {
  return (percentage / 100) * subtotal;
}

double extractLatLong(
  LatLng inputLatLong,
  bool isLat,
) {
  // output inputLatLong as latitude or longitude as double if isLat
  if (isLat) {
    return inputLatLong.latitude;
  } else {
    return inputLatLong.longitude;
  }
}

String ffLatLngToString(LatLng fFLatLng) {
  return '${fFLatLng.latitude.toStringAsFixed(6)},${fFLatLng.longitude.toStringAsFixed(6)}';
}
