import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;

void main() => runApp(const StudyGenie());

class StudyGenie extends StatelessWidget {
  const StudyGenie({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'StudyGenie',
    theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
    home: const QuestionScreen(),
  );
}

class QuestionScreen extends StatefulWidget {
  const QuestionScreen({super.key});
  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  final controller = TextEditingController();
  final formKey = GlobalKey<FormState>();
  bool busy = false;
  bool success = false;
  String answer = '';
  String mode = 'explain';
  final history = <Map<String,String>>[];
  static const baseUrl = String.fromEnvironment('API_URL',
      defaultValue: 'http://localhost:8000');

  Future<void> submit() async {
    if (busy || !formKey.currentState!.validate()) return;
    setState(() { busy = true; answer = ''; success = false; });
    final question = controller.text.trim();
    bool ok = false;
    String message;
    try {
      final response = await http.post(Uri.parse('$baseUrl/ask'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'question': question, 'mode': mode, 'history': history.reversed.take(6).toList().reversed.map((turn) => turn.map((k,v) => MapEntry(k, v.length > 4000 ? v.substring(0,4000) : v))).toList(), 'minutes': 30}),
      ).timeout(const Duration(seconds: 45));
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      ok = response.statusCode == 200 && data['success'] == true;
      message = data['message'] is String
          ? data['message'] as String : 'Unexpected response. Please retry.';
    } catch (_) {
      message = 'Unable to connect to StudyGenie. Please try again.';
    }
    if (!mounted) return;
    setState(() { answer = message; success = ok; busy = false; if (ok) { history.add({'question': question, 'answer': message}); controller.clear(); } });
  }

  @override
  void dispose() { controller.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('StudyGenie')),
    body: Center(child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 720),
      child: ListView(padding: const EdgeInsets.all(24), children: [
        Text('What would you like to learn?', style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 16),
        DropdownButton<String>(value: mode, items: const [DropdownMenuItem(value: 'explain', child: Text('Explain topic')), DropdownMenuItem(value: 'guide', child: Text('30-minute study guide'))], onChanged: busy ? null : (v) => setState(() => mode = v!)),
        Form(key: formKey, child: TextFormField(
          controller: controller,
          enabled: !busy,
          maxLength: 8000,
          minLines: 3, maxLines: 6,
          decoration: const InputDecoration(labelText: 'Study question', border: OutlineInputBorder()),
          validator: (value) => value == null || value.trim().isEmpty
            ? 'Please enter a study question.' : null,
        )),
        const SizedBox(height: 12),
        FilledButton(onPressed: busy ? null : submit,
          child: Text(busy ? 'Thinking...' : 'Ask StudyGenie')),
        if (history.isNotEmpty) Wrap(spacing: 8, children: [TextButton(onPressed: busy ? null : () async { await Clipboard.setData(ClipboardData(text: history.map((t) => 'Q: ${t['question']}\nA: ${t['answer']}').join('\n\n'))); if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Session copied'))); }, child: const Text('Copy session')), TextButton(onPressed: busy ? null : () => setState(() { history.clear(); answer = ''; }), child: const Text('Clear session'))]),
        if (history.length > 1) ...history.take(history.length-1).map((t) => ExpansionTile(title: Text(t['question']!), children: [SelectableText(t['answer']!)])),
        const Text('AI responses may be incorrect. Check important claims against course sources.'),
        if (busy) const Padding(padding: EdgeInsets.all(16), child: LinearProgressIndicator()),
        if (answer.isNotEmpty) Card(child: Padding(padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(success ? 'Explanation' : 'Unable to answer',
              style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            SelectableText(answer),
          ]))),
      ]),
    )),
  );
}
