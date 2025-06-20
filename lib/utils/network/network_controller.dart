import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../components/snackbar/app_snackbar.dart';

class NetworkManager extends GetxController {
  static NetworkManager get instance => Get.find();

  BuildContext context;
  NetworkManager(this.context);

  final Connectivity _connectivity = Connectivity();
  late StreamSubscription<List<ConnectivityResult>> _connectivitySubscription;  // Update the type here
  final Rx<ConnectivityResult> _connectionStatus = ConnectivityResult.none.obs;

  // Flag to prevent showing toast during hot restart
  bool _isFirstCheck = true;

  @override
  void onInit() {
    super.onInit();
    // Delay initial connectivity check to avoid early false detection
    Future.delayed(Duration(seconds: 1), () {
      isConnected();
    });

    // Update the listener to handle a list of ConnectivityResult
    _connectivitySubscription =
        _connectivity.onConnectivityChanged.listen((List<ConnectivityResult> results) {
          _updateConnectionStatus(results);
        });
  }

  // Update the connection status based on changes in connectivity and show a relevant popup for no internet connection.
  Future<void> _updateConnectionStatus(List<ConnectivityResult> results) async {
    print("SSSSSSSSSSSSSSSS");
    print('Connectivity result: $results');  // Debugging line
    _connectionStatus.value = results.isNotEmpty ? results.first : ConnectivityResult.none;

    // Only show the toast if the connection was lost
    if (_connectionStatus.value == ConnectivityResult.none && _isFirstCheck) {
      // AppSnackBar.showToast(message: "You are currently offline.");
      _isFirstCheck = false; // Prevent showing the toast again during this session
    }
  }

  // Check the internet connection status
  // Return 'true' if connected, 'false' otherwise
  Future<bool> isConnected() async {
    try {
      final result = await _connectivity.checkConnectivity();
      if (result == ConnectivityResult.none) {
        // Only show the toast during initial check
        if (_isFirstCheck) {
          AppSnackBar.showToast(message: "You are currently offlineeeeee.");
          _isFirstCheck = false;
        }
        return false;
      } else {
        return true;
      }
    } on PlatformException catch (_) {
      return false;
    }
  }

  // Dispose or close the native connectivity status
  @override
  void onClose() {
    super.onClose();
    _connectivitySubscription.cancel();
  }
}

// class NetworkManager extends GetxController {
//   static NetworkManager get instance => Get.find();
//
//   BuildContext context;
//   NetworkManager(this.context);
//
//   final Connectivity _connectivity = Connectivity();
//   late StreamSubscription<ConnectivityResult> _connectivitySubscription;
//   final Rx<ConnectivityResult> _connectionStatus = ConnectivityResult.none.obs;
//
//   // Flag to prevent showing toast during hot restart
//   bool _isFirstCheck = true;
//
//   @override
//   void onInit() {
//     super.onInit();
//     // Delay initial connectivity check to avoid early false detection
//     Future.delayed(Duration(seconds: 1), () {
//       isConnected();
//     });
//     _connectivitySubscription =
//         _connectivity.onConnectivityChanged.listen(_updateConnectionStatus);
//   }
//
//   // Update the connection status based on changes in connectivity and show a relevant popup for no internet connection.
//   Future<void> _updateConnectionStatus(ConnectivityResult result) async {
//     print("SSSSSSSSSSSSSSSS");
//     print('Connectivity result: $result');  // Debugging line
//     _connectionStatus.value = result;
//
//     // Only show the toast if the connection was lost
//     if (result == ConnectivityResult.none && _isFirstCheck) {
//       // AppSnackBar.showToast(message: "You are currently offline.");
//       _isFirstCheck = false; // Prevent showing the toast again during this session
//     }
//   }
//
//   // Check the internet connection status
//   // Return 'true' if connected, 'false' otherwise
//   Future<bool> isConnected() async {
//     try {
//       final result = await _connectivity.checkConnectivity();
//       if (result == ConnectivityResult.none) {
//         // Only show the toast during initial check
//         if (_isFirstCheck) {
//           AppSnackBar.showToast(message: "You are currently offlineeeeee.");
//           _isFirstCheck = false;
//         }
//         return false;
//       } else {
//         return true;
//       }
//     } on PlatformException catch (_) {
//       return false;
//     }
//   }
//
//   // Dispose or close the native connectivity status
//   @override
//   void onClose() {
//     super.onClose();
//     _connectivitySubscription.cancel();
//   }
// }

// class NetworkManager extends GetxController {
//   static NetworkManager get instance => Get.find();
//
//   BuildContext context;
//   NetworkManager(this.context);
//
//   final Connectivity _connectivity = Connectivity();
//   late StreamSubscription<ConnectivityResult> _connectivitySubscription;
//   final Rx<ConnectivityResult> _connectionStatus = ConnectivityResult.none.obs;
//
//   // Initialize the network manager and set up a stream to continualty check the connection status.
//   @override
//   void onInit() {
//     super.onInit();
//     isConnected();
//     _connectivitySubscription =
//         _connectivity.onConnectivityChanged.listen(_updateConnectionStatus);
//   }
//
//   // Update the connection status based on changes in connectivity and show a relevant popup for no internet connection.
//   Future<void> _updateConnectionStatus(ConnectivityResult result) async {
//     print("SSSSSSSSSSSSSSSS");
//     print('Connectivity result: $result');  // Debugging line
//     _connectionStatus.value = result;
//     if (result == ConnectivityResult.none) {
//       AppSnackBar.showToast(message: "You are currently offline.");
//     }
//   }
//
//
//   // Check the internet connection status
//   // Return 'true' if connected, 'false' otherwise
//   Future<bool> isConnected() async {
//     try {
//       final result = await _connectivity.checkConnectivity();
//       if (result == ConnectivityResult.none) {
//         AppSnackBar.showToast(message: "You are currently offlineeeeee.");
//         return false;
//       } else {
//         return true;
//       }
//     } on PlatformException catch (_) {
//       return false;
//     }
//   }
//
//   // Dispose or close the native connectivity status
//   @override
//   void onClose() {
//     super.onClose();
//     _connectivitySubscription.cancel();
//   }
// }
