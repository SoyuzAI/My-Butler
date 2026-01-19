import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_server/serverpod_auth_server.dart';
import '../generated/protocol.dart';

class SubscriptionEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  Future<int> _getVerifiedUserId(Session session) async {
    final int? authId = (await session.authenticated)?.userId;
    if (authId == null) {
      throw Exception('User not authenticated');
    }
    
    // Fetch UserInfo directly
    final userInfo = await UserInfo.db.findById(session, authId);
    if (userInfo == null || userInfo.email == null) {
       throw Exception('User info invalid');
    }
    
    // Find custom user by email to get the correct Primary Key
    final user = await User.db.findFirstRow(session, where: (t) => t.email.equals(userInfo.email!));
    
    if (user != null) {
      return user.id!;
    }

    // Auto-create if missing (failsafe)
    final newUser = User(
      email: userInfo.email!,
      name: userInfo.userName ?? userInfo.email!.split('@')[0],
      createdAt: DateTime.now(),
    );
    final inserted = await User.db.insertRow(session, newUser);
    return inserted.id!;
  }

  Future<void> createSubscription(Session session, Subscription subscription) async {
    final userId = await _getVerifiedUserId(session);
    
    // Force userId to match the authenticated session
    subscription.userId = userId;

    final inserted = await Subscription.db.insertRow(session, subscription);
    
    // Create Alerts
    // 1. Popup - 3 days before
    final popupAlert = Alert(
       subscriptionId: inserted.id!,
       channel: 'popup',
       type: 'renewal_warning',
       scheduledAt: inserted.renewalDate.subtract(Duration(days: 3)),
    );
    await Alert.db.insertRow(session, popupAlert);

    // 2. Email - 1 day before
    final emailAlert = Alert(
       subscriptionId: inserted.id!,
       channel: 'email',
       type: 'renewal_warning',
       scheduledAt: inserted.renewalDate.subtract(Duration(days: 1)),
    );
    await Alert.db.insertRow(session, emailAlert);
  }

  Future<void> updateSubscription(Session session, Subscription subscription) async {
    final userId = await _getVerifiedUserId(session);

    // Verify ownership
    final existing = await Subscription.db.findById(session, subscription.id!);
    if (existing == null || existing.userId != userId) {
      throw Exception('Subscription not found or access denied');
    }

    // Ensure we don't change ownership
    subscription.userId = userId;
    
    await Subscription.db.updateRow(session, subscription);
  }

  Future<void> deleteSubscription(Session session, int id) async {
    final userId = await _getVerifiedUserId(session);

    // Verify ownership before deleting
    final existing = await Subscription.db.findById(session, id);
    if (existing == null || existing.userId != userId) {
       throw Exception('Subscription not found or access denied');
    }

    await Subscription.db.deleteWhere(session, where: (t) => t.id.equals(id));
  }

  Future<List<Subscription>> getAllSubscriptions(Session session) async {
    final userId = await _getVerifiedUserId(session);

    return await Subscription.db.find(
      session, 
      where: (t) => t.userId.equals(userId),
      orderBy: (t) => t.renewalDate,
    );
  }

  Future<List<Alert>> getAlerts(Session session) async {
    final userId = await _getVerifiedUserId(session);

    // 1. Get all subscription IDs for this user
    final subscriptions = await Subscription.db.find(
      session,
      where: (t) => t.userId.equals(userId),
    );
    
    if (subscriptions.isEmpty) {
      return [];
    }

    final subscriptionIds = subscriptions.map((s) => s.id!).toSet();

    // 2. Find alerts linked to these subscriptions
    return await Alert.db.find(
      session,
      where: (t) => t.subscriptionId.inSet(subscriptionIds),
    );
  }
}
