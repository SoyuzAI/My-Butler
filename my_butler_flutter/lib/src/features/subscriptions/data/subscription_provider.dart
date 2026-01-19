import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_butler_client/my_butler_client.dart';
import '../../../../main.dart';

final subscriptionListProvider = FutureProvider<List<Subscription>>((ref) async {
  return await client.subscription.getAllSubscriptions();
});

final monthlySpendProvider = Provider<double>((ref) {
  final subscriptions = ref.watch(subscriptionListProvider).asData?.value ?? [];
  double total = 0;
  for (var sub in subscriptions) {
    if (sub.status == 'active') { // Assuming 'active' string
        // Logic for converting yearly to monthly could go here, for now assuming amount is normalized or adding simplistic logic
        // Plan said: billingCycle (monthly / yearly / custom).
        // MVP simplification: just sum amount if monthly, amount/12 if yearly.
        if (sub.billingCycle == 'monthly') {
            total += sub.amount;
        } else if (sub.billingCycle == 'yearly') {
            total += sub.amount / 12;
        }
    }
  }
  return total;
});

final upcomingRenewalsProvider = Provider<List<Subscription>>((ref) {
   final subscriptions = ref.watch(subscriptionListProvider).asData?.value ?? [];
   final now = DateTime.now();
   final future = now.add(const Duration(days: 30));
   
   return subscriptions.where((s) {
       return s.status == 'active' && s.renewalDate.isAfter(now) && s.renewalDate.isBefore(future);
   }).toList();
});
