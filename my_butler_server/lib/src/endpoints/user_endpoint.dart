import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_server/serverpod_auth_server.dart';
import '../generated/protocol.dart';

class UserEndpoint extends Endpoint {
  Future<User> getOrCreateUser(Session session, String? email) async {
    // 1. Verify Authentication via Key
    final int? authId = (await session.authenticated)?.userId;
    if (authId == null) {
      throw Exception('User not authenticated');
    }

    // 2. Fetch Verified User Info
    final userInfo = await UserInfo.db.findById(session, authId);
    if (userInfo == null || userInfo.email == null) {
      throw Exception('User info not found');
    }

    final verifiedEmail = userInfo.email!;
    // final verifiedEmail = email!; // POC: Trust input

    // 3. Find or Create User based on VERIFIED email
    final existing = await User.db.findFirstRow(session, where: (t) => t.email.equals(verifiedEmail));
    if (existing != null) {
      return existing;
    }
    
    final newUser = User(
      email: verifiedEmail,
      name: verifiedEmail.split('@')[0],
      createdAt: DateTime.now(),
    );
    return await User.db.insertRow(session, newUser);
  }

  Future<String?> updateUser(Session session, User user) async {
    final int? authId = (await session.authenticated)?.userId;
    if (authId == null) {
      return 'User not authenticated';
    }
    
    // Note: This authId is the Serverpod Auth User ID (table serverpod_user_info)
    // The user.id is the Custom User ID (table my_butler_user)
    // We need to verify that the custom user maps to this auth user?
    // Actually, SubscriptionEndpoint manages this mapping.
    // For UserEndpoint, we are updating the Custom User.
    // We should strictly fetch the Custom User by Email (from UserInfo) to confirm identity.
    
    final userInfo = await UserInfo.db.findById(session, authId);
    if (userInfo == null || userInfo.email == null) {
      return 'User info invalid';
    }
    
    // Find the custom user ID for this email
    final currentUser = await User.db.findFirstRow(session, where: (t) => t.email.equals(userInfo.email!));
    if (currentUser == null) {
      return 'User profile not found';
    }
    
    final userId = currentUser.id;
    // final userId = user.id; // POC: Trust input

    if (user.id == null || user.id != userId) {
      return 'You can only update your own profile';
    }
    
    // Check if email is already taken by a OTHER user
    final existing = await User.db.findFirstRow(
      session, 
      where: (t) => t.email.equals(user.email) & t.id.notEquals(userId),
    );
    
    if (existing != null) {
      return 'Email already taken';
    }

    await User.db.updateRow(session, user);
    return null;
  }
}
