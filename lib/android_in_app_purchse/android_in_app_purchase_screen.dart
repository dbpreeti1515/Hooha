import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'android_in_app_purchase_controller.dart';

class AndroidInAppPurchaseScreen extends StatelessWidget {
  const AndroidInAppPurchaseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Bind controller (singleton via Get.put if not already)
    Get.put(AndroidInAppPurchaseController());

    return Scaffold(
      appBar: AppBar(title: const Text('Subscribe to Premium')),
      body: Obx(() {
        final controller = Get.find<AndroidInAppPurchaseController>();
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.errorMessage.value.isNotEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Error: ${controller.errorMessage.value}'),
                ElevatedButton(
                  onPressed: controller.initialize,
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }

        if (!controller.isAvailable.value) {
          return const Center(child: Text('IAP not available on this device.'));
        }

        if (controller.isSubscribed.value) {
          return const Center(child: Text('You are already subscribed!'));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.products.length,
          itemBuilder: (context, index) {
            final product = controller.products[index];
            return Card(
              child: ListTile(
                title: Text(product.title),
                subtitle: Text(product.description),
                trailing: Text(product.price, style: const TextStyle(fontWeight: FontWeight.bold)),
                onTap: controller.isPurchasing.value
                    ? null
                    : () => controller.buySubscription(product),
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.find<AndroidInAppPurchaseController>().restorePurchases(),
        child: const Icon(Icons.restore),
      ),
    );
  }
}