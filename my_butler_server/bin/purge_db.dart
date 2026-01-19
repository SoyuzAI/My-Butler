import 'package:serverpod/serverpod.dart';
import 'package:my_butler_server/src/generated/protocol.dart';
import 'package:my_butler_server/src/generated/endpoints.dart';

void main(List<String> args) async {
  print('WARNING: This will delete ALL users and subscriptions.');
  // Pass --apply-migrations=false via args if needed, or just let it be.
  final pod = Serverpod(args, Protocol(), Endpoints());
  final session = await pod.createSession(enableLogging: false);

  try {
    print('Deleting subscriptions...');
    final subs = await Subscription.db.deleteWhere(session, where: (t) => Constant.bool(true));
    print('Deleted $subs subscriptions.');
    
    print('Deleting alerts...');
    final alerts = await Alert.db.deleteWhere(session, where: (t) => Constant.bool(true));
    print('Deleted $alerts alerts.');

    print('Deleting users...');
    final users = await User.db.deleteWhere(session, where: (t) => Constant.bool(true));
    print('Deleted $users users.');
    
    print('Database purged successfully.');
  } catch (e) {
    print('Error: $e');
  } finally {
    await session.close();
  }
}
