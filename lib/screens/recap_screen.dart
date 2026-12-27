import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import '../models/movie.dart';
import '../services/recap_api.dart';
import '../services/user_data_service.dart';

class RecapScreen extends StatefulWidget {
  const RecapScreen({super.key, required this.movie});
  final Movie movie;
  @override
  State<RecapScreen> createState() => _RecapScreenState();
}

class _RecapScreenState extends State<RecapScreen> {
  final _tts = FlutterTts();
  bool myanmar = true;
  bool loading = false;
  String? generated;
  String? error;
  String length = 'standard';

  @override
  void initState() {
    super.initState();
    UserDataService().saveHistory(widget.movie.id);
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  Future<void> _generate() async {
    setState(() { loading = true; error = null; generated = null; });
    try {
      final text = await RecapApi.generate(
        title: widget.movie.title,
        sourceText: widget.movie.synopsis,
        language: myanmar ? 'my' : 'en',
        length: length,
      );
      if (mounted) setState(() => generated = text);
    } catch (e) {
      if (mounted) setState(() => error = e.toString().replaceFirst('Exception: ', ''));
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  Future<void> _speak() async {
    final text = generated;
    if (text == null || text.isEmpty) return;
    await _tts.setLanguage(myanmar ? 'my-MM' : 'en-US');
    await _tts.setSpeechRate(0.45);
    await _tts.speak(text);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(widget.movie.title), actions: [
      TextButton(onPressed: () => setState(() { myanmar = !myanmar; generated = null; }),
        child: Text(myanmar ? 'EN' : 'မြန်မာ')),
    ]),
    body: ListView(padding: const EdgeInsets.all(18), children: [
      Text(myanmar ? 'AI ဇာတ်လမ်းအကျဉ်းချုပ်' : 'AI Story Recap',
        style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      Text('${widget.movie.year} • ${widget.movie.genre}', style: const TextStyle(color: Colors.white60)),
      const SizedBox(height: 18),
      Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: const Color(0xFF25191B), borderRadius: BorderRadius.circular(12)),
        child: Text(myanmar ? 'ဤနမူနာ Movie Data ကိုသာ အသုံးပြုထားသည်။ ထုတ်ဝေမည့် Recap အတွက် ခွင့်ပြုချက်ရရှိထားသော ဇာတ်လမ်းအရင်းအမြစ်ကို Backend သို့ ပေးပို့ပါ။'
          : 'Use only source material that you own or are authorized to use. Generated recaps should be reviewed before publication.',
          style: const TextStyle(color: Colors.white70, height: 1.5))),
      const SizedBox(height: 16),
      DropdownButtonFormField<String>(value: length, decoration: const InputDecoration(labelText: 'Recap length', border: OutlineInputBorder()),
        items: const [
          DropdownMenuItem(value: 'short', child: Text('Short')),
          DropdownMenuItem(value: 'standard', child: Text('Standard')),
          DropdownMenuItem(value: 'detailed', child: Text('Detailed')),
        ], onChanged: (v) => setState(() => length = v ?? 'standard')),
      const SizedBox(height: 12),
      SizedBox(width: double.infinity, child: FilledButton.icon(
        onPressed: loading ? null : _generate,
        icon: loading ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Icons.auto_awesome),
        label: Text(loading ? 'Generating...' : (myanmar ? 'AI Recap ဖန်တီးမယ်' : 'Generate AI Recap')),
      )),
      if (error != null) Padding(padding: const EdgeInsets.only(top: 12), child: Text(error!, style: const TextStyle(color: Colors.redAccent))),
      if (generated != null) ...[
        const SizedBox(height: 22),
        Row(children: [
          Expanded(child: Text(myanmar ? 'ဖန်တီးပြီးသော Recap' : 'Generated Recap', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
          IconButton(onPressed: _speak, icon: const Icon(Icons.volume_up)),
          IconButton(onPressed: () => _tts.stop(), icon: const Icon(Icons.stop_circle_outlined)),
        ]),
        SelectableText(generated!, style: const TextStyle(height: 1.75, fontSize: 16, color: Colors.white70)),
        const SizedBox(height: 12),
        const Text('Draft only — human review is required before publishing.', style: TextStyle(color: Colors.amber, fontSize: 12)),
      ],
    ]),
  );
}
