import 'package:serverpod/serverpod.dart';

class AiEndpoint extends Endpoint {
  Future<String> ask(Session session, String prompt) async {
    // Stub implementation for MVP
    return "This is a mock response from My Butler AI for prompt: $prompt";
  }
}
