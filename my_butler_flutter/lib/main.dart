import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_butler_client/my_butler_client.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';
import 'package:serverpod_auth_shared_flutter/serverpod_auth_shared_flutter.dart';
import 'src/features/dashboard/presentation/dashboard_screen.dart';
import 'src/theme/app_theme.dart';

import 'package:shared_preferences/shared_preferences.dart';

// Initialize Serverpod Client
var client = Client(
  'https://my-butler-server-619514705439.us-central1.run.app/',
  authenticationKeyManager: FlutterAuthenticationKeyManager(),
)..connectivityMonitor = FlutterConnectivityMonitor();

late SharedPreferences prefs;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  prefs = await SharedPreferences.getInstance();
  runApp(const ProviderScope(child: MyButlerApp()));
}

final userEmailProvider = NotifierProvider<UserEmailNotifier, String>(UserEmailNotifier.new);

class UserEmailNotifier extends Notifier<String> {
  static const _storageKey = 'user_email';

  @override
  String build() {
    return prefs.getString(_storageKey) ?? 'test@user.com';
  }
  
  void setEmail(String email) {
    state = email;
    prefs.setString(_storageKey, email);
  }
}

final userProvider = FutureProvider<User>((ref) async {
  final email = ref.watch(userEmailProvider);
  return await client.user.getOrCreateUser(email);
});

class MyButlerApp extends ConsumerWidget {
  const MyButlerApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Eagerly initialize user
    ref.watch(userProvider);
    
    return MaterialApp(
      title: 'My Butler',
      theme: AppTheme.darkTheme,
      home: const DashboardScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
