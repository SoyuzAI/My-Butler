import 'package:postgres/postgres.dart';

void main() async {
  final endpoint = Endpoint(
    host: '35.193.187.205',
    port: 5432,
    database: 'my_butler', 
    username: 'postgres',
    password: 'superSecretPassword123',
    // Serverpod often requires SSL but Cloud Run public IP might not if unauthorized-networks is 0.0.0.0/0
    // Try without SSL first, as requiredSsl: false in our config
  );

  final connection = await Connection.open(
    endpoint,
    settings: ConnectionSettings(
      sslMode: SslMode.disable, // Explicitly disable SSL for this test
    ),
  );

  try {
    print('Testing connection to ${endpoint.host}...');
    final result = await connection.execute('SELECT 1');
    print('Connection Successful! Result: $result');
  } catch (e) {
    print('Connection Failed: $e');
  } finally {
    await connection.close();
  }
}
