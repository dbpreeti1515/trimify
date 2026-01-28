import 'dart:io' show File;

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http show get;
import 'package:open_file/open_file.dart' show ResultType, OpenFile;
import 'package:path_provider/path_provider.dart' show getApplicationDocumentsDirectory;
import 'package:url_launcher/url_launcher.dart';


import '../../../data/datasources/remote/network_api_service.dart' show ResponseType;
import '../../../utils/ApiResponseHndler/api_response_handler.dart' show ApiResponseHandler;
import '../../../utils/components/snackbar/app_snackbar.dart' show AppSnackBar;
import '../../../utils/constants/enum.dart' show SnackbarType;
import '../models/whitelisting_model.dart' show WhiteListingModel;
import '../repository/profile_repository.dart' show ProfileRepository;  // For parsing JSON data

class WhiteListingController extends GetxController {
  var whiteListingData = Rx<WhiteListingModel?>(null); // Holds the data
  var isLoading = false.obs; // Loading state
  var errorMessage = ''.obs; // Error message

  // Fetch white listing data
  Future<void> fetchWhiteListingData(BuildContext context) async {
    whiteListingData.value = null; // Reset the data
    errorMessage.value = ''; // Reset the error message

    try {
      isLoading.value = true;

      // Replace this URL with the actual endpoint to fetch white listing data
      final ResponseType response = await ProfileRepository().fetchWhiteListingCategory();

      if (response.isNotEmpty) {
        bool isSuccess = ApiResponseHandler.handleResponse(
            response: response,
            context: context,
            onSuccess: (message) {
              whiteListingData.value = WhiteListingModel.fromJson(response);
            },
            onError: (message){
              errorMessage.value =  message;
            }

        );


        if (!isSuccess) {

          print("Payment history fetch was not successful according to API response.");
        }
      }

      isLoading.value = false;
    } catch (e) {
      isLoading.value = false;
      errorMessage.value = 'Failed to fetch white listing data. Please try again later.';
      print('Error fetching white listing data: $e');
    }
  }

  RxSet<int> downloadingIndexes = <int>{}.obs; // To track which item is downloading
  RxString invoiceDownloadError = ''.obs;

  // --- Invoice Download and Open Logic (Moved from PaymentHistoryController) ---
  Future<void> downloadAndOpenPdf(BuildContext context, String? pdfUrl, int index) async {
    if (pdfUrl == null || pdfUrl.isEmpty) {
      AppSnackBar.showSnackbar(
          type: SnackbarType.warning,
          title: 'PDF URL not available',
          message: 'No PDF link provided for this category.',
          context: context);
      return;
    }

    downloadingIndexes.add(index);
    invoiceDownloadError.value = '';

    try {
      final Uri uri = Uri.parse(pdfUrl);

      // Try to launch directly first (for web PDFs, etc.)
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
        AppSnackBar.showSnackbar(
            type: SnackbarType.info,
            title: 'Opening PDF...',
            context: context);
        return; // If successful, no need to download
      }

      // If direct launch fails, attempt to download and open locally
      AppSnackBar.showSnackbar(
          type: SnackbarType.info,
          title: 'Downloading PDF...',
          context: context);

      final directory = await getApplicationDocumentsDirectory();
      final fileName = 'whitelisting_${DateTime.now().millisecondsSinceEpoch}.pdf';
      final filePath = '${directory.path}/$fileName';
      final file = File(filePath);

      // Check if the file already exists (e.g., if re-downloaded recently)
      if (await file.exists()) {
        _openFileLocally(filePath, context);
        return;
      }

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        await file.writeAsBytes(response.bodyBytes);
        _openFileLocally(filePath, context);
      } else {
        throw 'Failed to download PDF. Status code: ${response.statusCode}';
      }
    } catch (e) {
      invoiceDownloadError.value = e.toString();
      AppSnackBar.showSnackbar(
          type: SnackbarType.error,
          title: 'Error opening PDF',
          message: e.toString(),
          context: context);
    } finally {
      downloadingIndexes.remove(index);
    }
  }

  void _openFileLocally(String filePath, BuildContext context) async {
    final file = File(filePath);
    if (await file.exists()) {
      final result = await OpenFile.open(filePath, type: "application/pdf");

      if (result.type == ResultType.error) {
        // Fallback to browser if local open fails
        AppSnackBar.showSnackbar(
            type: SnackbarType.warning,
            title: 'Could not open PDF locally',
            message: 'Attempting to open in browser. Error: ${result.message}',
            context: context);
        openPdfInBrowser(file.uri.toString(), context); // Use file.uri for local file
      } else {
        AppSnackBar.showSnackbar(
            type: SnackbarType.info,
            title: 'PDF Opened Successfully',
            context: context);
      }
    } else {
      AppSnackBar.showSnackbar(
          type: SnackbarType.error,
          title: 'File not found',
          message: 'The downloaded PDF file does not exist locally.',
          context: context);
    }
  }

  /// Opens the PDF in a browser (fallback)
  Future<void> openPdfInBrowser(String url, BuildContext context) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
      AppSnackBar.showSnackbar(
          type: SnackbarType.info,
          title: 'Opening PDF in browser',
          context: context);
    } else {
      AppSnackBar.showSnackbar(
          type: SnackbarType.error,
          title: 'Could not open PDF in browser',
          message: 'No application found to handle the URL: $url',
          context: context);
    }
  }

}


