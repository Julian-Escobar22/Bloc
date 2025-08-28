import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../domain/entities/task.dart';

abstract class CreateNotifier { Future<void> onCreated(Task task); }

class WebhookCreateNotifier implements CreateNotifier {
  final String url; WebhookCreateNotifier(this.url);
  @override Future<void> onCreated(Task t) async {
    try {
      await http.post(Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'event':'task_created','payload':{'id':t.id,'title':t.title,'priority':t.priority}})
      );
    } catch (_) {}
  }
}
class NoopCreateNotifier implements CreateNotifier { @override Future<void> onCreated(Task t) async {} }
