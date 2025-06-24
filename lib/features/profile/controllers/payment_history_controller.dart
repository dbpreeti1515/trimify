import 'dart:io';

import 'package:desa/data/datasources/remote/network_api_service.dart';
import 'package:desa/features/profile/models/payment_history_model.dart';
import 'package:desa/features/profile/repository/profile_repository.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';
import '../../../utils/ApiResponseHndler/api_response_handler.dart' show ApiResponseHandler;
import '../../../utils/components/snackbar/app_snackbar.dart' show AppSnackBar;
import '../../../utils/constants/enum.dart' show SnackbarType;

class PaymentHistoryController extends GetxController {


  var paymentHistoryData = Rx<PaymentHistoryModel?>(null);
  var isLoading = false.obs;
  var errorMessage = ''.obs;



  Future<void> fetchPaymentHistory(BuildContext context) async {
    paymentHistoryData.value = null; // Reset data
    errorMessage.value = ''; // Reset error message
    try {
      isLoading.value = true;

      final ResponseType response = await ProfileRepository().fetchPaymentHistory();

      if (response.isNotEmpty) {
        bool isSuccess = ApiResponseHandler.handleResponse(
          response: response,
          context: context,
          onSuccess: (message) {
            paymentHistoryData.value = PaymentHistoryModel.fromJson(response);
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
      errorMessage.value = 'Failed to fetch payment history. Please try again later.';
      print('Error fetching payment history: $e');
      // Show a snackbar for network/parsing errors as well
      AppSnackBar.showSnackbar(
          type: SnackbarType.error, title: errorMessage.value, context: context);
    }
  }
  // Fetch FAQ data
  // Future<void> fetchPaymentHistory() async {
  //   paymentHistoryData.value = null; // Reset FAQ data
  //   errorMessage.value = ''; // Reset error message
  //   try {
  //     isLoading.value = true;
  //
  //     // Fetch data from the repository
  //     final ResponseType response = await ProfileRepository().fetchPaymentHistory();
  //     if (response.isNotEmpty) {
  //       paymentHistoryData.value = PaymentHistoryModel.fromJson(response);
  //     }
  //
  //
  //
  //     isLoading.value = false;
  //   } catch (e) {
  //     isLoading.value = false;
  //     errorMessage.value = 'Failed to fetch FAQs. Please try again later.';
  //     print('Error fetching FAQs: $e');
  //   }
  // }

    RxSet<int> downloadingIndexes = <int>{}.obs;
    RxString invoiceDownloadError = ''.obs;

    Future<void> downloadInvoice(BuildContext context, String downloadAbleInvoiceUrl, int index) async {
      downloadingIndexes.add(index);  // Mark this index as loading
      invoiceDownloadError.value = '';
      // currentDownloadingOrderId.value =
      //     orderId; // Set the current downloading order

      try {

          String invoiceUrl = downloadAbleInvoiceUrl;
          final directory = await getApplicationDocumentsDirectory();
          final filePath = '${directory.path}/invoice_trimify_${DateTime.now().millisecondsSinceEpoch}.pdf';
          final file = File(filePath);


          // Check if the file already exists
          if (await file.exists()) {
            _openInvoice(filePath,context);
            return;
          }

          // Start downloading the invoice
          final pdfResponse = await http.get(Uri.parse(invoiceUrl));

          if (pdfResponse.statusCode == 200) {
            await file.writeAsBytes(pdfResponse.bodyBytes);
            // AppSnackBar.showToast( message: pdfResponse['message']);
            _openInvoice(filePath,context);
          } else {
            throw 'Something went wrong';
          }

      } catch (e) {
        invoiceDownloadError.value = e.toString();
        AppSnackBar.showToast(message: "${e}: ${invoiceDownloadError.value}");
      } finally {
        downloadingIndexes.remove(index);  // Remove loading state for this index
      }
    }

    void _openInvoice(String filePath,BuildContext context) async {

      final file = File(filePath);
      if (await file.exists()) {
        final result = await OpenFile.open(filePath, type: "application/pdf");


        if (result.type == ResultType.error) {
          openInvoiceInBrowser(filePath,context); // Fallback to browser
        }
      } else {
        openInvoiceInBrowser(filePath,context);
      }
    }

    /// Opens the invoice in a browser (fallback)
    Future<void> openInvoiceInBrowser(String invoiceUrl,BuildContext context) async {
      if (await canLaunchUrl(Uri.parse(invoiceUrl))) {
        await launchUrl(Uri.parse(invoiceUrl),
            mode: LaunchMode.externalApplication);
      } else {
        throw "Could not launch $invoiceUrl";
      }
    }


}