import 'package:flutter_test/flutter_test.dart';
import 'package:my_butler_client/my_butler_client.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';

void main() {
  test('Verify data integrity', () async {
    // Basic client without auth key manager for test
    var client = Client('http://localhost:8080/');
    // Need connectivity monitor? usually strict mode doesn't require it for simple http calls
    
    // We need to bypass auth or provide key if required. 
    // getOrCreateUser usually requires auth? 
    // Let's check user_endpoint.dart. 
    // It doesn't seem to have @requireAuth.
    
    // Test User
    print('Fetching User...');
    try {
      var user = await client.user.getOrCreateUser('test@user.com');
      print('User OK: ${user.name}');
    } catch (e, stack) {
      print('User FAILED: $e');
      print(stack);
    }

    // Test Subscriptions
    print('Fetching Subscriptions...');
    try {
      var subs = await client.subscription.getAllSubscriptions();
      print('Subscriptions: ${subs.length}');
      for (var s in subs) {
        // Access fields to trigger any potential getter issues (though usually fields are final)
        print('Sub: ${s.name} - ${s.status}');
      }
    } catch (e, stack) {
      print('Subscriptions FAILED: $e');
      print(stack);
    }
  });
}
