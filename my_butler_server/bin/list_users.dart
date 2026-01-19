import 'package:serverpod/serverpod.dart';
import 'package:my_butler_server/src/generated/endpoints.dart';
import 'package:my_butler_server/src/generated/protocol.dart';

void main(List<String> args) async {
  // Pass --apply-migrations=false via args if needed, or just let it be.
  final pod = Serverpod(args, Protocol(), Endpoints());
  final session = await pod.createSession(enableLogging: false);

  try {
    print('Fetching users...');
    final users = await User.db.find(session);
    print('Found ${users.length} users:');
    for (var u in users) {
      print('ID: ${u.id}, Email: ${u.email}, Name: ${u.name}');
    }
  } catch (e) {
    print('Error: $e');
  } finally {
    await session.close();
  }
}
