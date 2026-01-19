import 'package:test/test.dart';
import 'package:my_butler_server/src/generated/protocol.dart';
import 'test_tools/serverpod_test_tools.dart';

void main() {
  withServerpod('Given Subscription endpoint', (sessionBuilder, endpoints) {
    test(
      'when calling `createSubscription` then an Alert is created',
      () async {
        // 1. Create a user first to satisfy foreign key
        // We'll use the user endpoint or direct DB insertion if possible.
        // Since we have endpoints.user, let's use it if possible, but getOrCreateUser might be easiest.
        final user = await endpoints.user.getOrCreateUser(sessionBuilder, 'test@example.com');
        
        final subscription = Subscription(
          userId: user.id!,
          name: 'Netflix',
          category: 'Entertainment',
          amount: 15.99,
          currency: 'USD',
          billingCycle: 'Monthly',
          renewalDate: DateTime.now().add(Duration(days: 30)),
          status: 'Active',
          createdAt: DateTime.now(),
        );

        // 2. Create the subscription via endpoint
        await endpoints.subscription.createSubscription(sessionBuilder, subscription);

        // 3. Verify Alert creation
        final alerts = await endpoints.subscription.getAlerts(sessionBuilder);
        expect(alerts, isNotEmpty);
        
        final createdSubscriptions = await endpoints.subscription.getAllSubscriptions(sessionBuilder);
        final createdSub = createdSubscriptions.firstWhere((s) => s.name == 'Netflix');
        
        final subAlerts = alerts.where((a) => a.subscriptionId == createdSub.id).toList();
        expect(subAlerts.length, equals(2));

        final popup = subAlerts.firstWhere((a) => a.channel == 'popup');
        final email = subAlerts.firstWhere((a) => a.channel == 'email');

        expect(popup.scheduledAt.year, equals(createdSub.renewalDate.subtract(Duration(days: 3)).year));
        expect(popup.scheduledAt.day, equals(createdSub.renewalDate.subtract(Duration(days: 3)).day));
        
        expect(email.scheduledAt.year, equals(createdSub.renewalDate.subtract(Duration(days: 1)).year));
        expect(email.scheduledAt.day, equals(createdSub.renewalDate.subtract(Duration(days: 1)).day));
      },
    );
  });
}
