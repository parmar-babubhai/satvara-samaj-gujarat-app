import 'package:flutter/material.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';

void main() {
  runApp(const SatvaraSamajApp());
}

class SatvaraSamajApp extends StatelessWidget {
  const SatvaraSamajApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Satvara Samaj Gujarat',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0D47A1)),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool loading = false;

  Future<void> loginWithFacebook() async {
    setState(() => loading = true);
    try {
      final LoginResult result = await FacebookAuth.instance.login(
        permissions: ['public_profile', 'email'],
      );
      if (result.status == LoginStatus.success) {
        final userData = await FacebookAuth.instance.getUserData();
        if (!mounted) return;
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => DashboardScreen(user: userData)),
        );
      } else {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('લોગિન પૂર્ણ થયું નથી: ${result.message}')),
        );
      }
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.account_balance, size: 76, color: Color(0xFF0D47A1)),
            const SizedBox(height: 16),
            const Text(
              'સમસ્ત સતવારા સમાજ – ગુજરાત',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('સમાજની સંપત્તિ સમાજની છે • હોદ્દો સેવા માટે છે', textAlign: TextAlign.center),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: loading ? null : loginWithFacebook,
                icon: const Icon(Icons.facebook),
                label: Text(loading ? 'જોડાઈ રહ્યું છે...' : 'Facebook દ્વારા સભ્ય જોડાઓ'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  final Map<String, dynamic> user;
  const DashboardScreen({super.key, required this.user});

  static const sections = [
    '1. સમાજ ડિરેક્ટરી',
    '2. સંપત્તિ રજિસ્ટર',
    '3. હોદ્દેદારોની યાદી',
    '4. મતદાન વ્યવસ્થા',
    '5. આવક-જાવક અને ઓડિટ',
    '6. ફરિયાદ કેન્દ્ર',
    '7. શિક્ષણ અને છાત્રાલય',
    '8. વિકાસકાર્યો મોનિટરિંગ',
    '9. સામાન્ય સભા',
    '10. દાન અને સેવા',
    '11. યુવા અને મહિલા',
    '12. દસ્તાવેજ આર્કાઇવ',
    '13. રિપોર્ટ કાર્ડ',
    '14. નિયમો અને બંધારણ',
    '15. જાહેર નોટિસ',
  ];

  @override
  Widget build(BuildContext context) {
    final name = user['name'] ?? 'સમાજ સભ્ય';
    return Scaffold(
      appBar: AppBar(title: Text('સ્વાગત: $name')),
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: sections.length,
        separatorBuilder: (_, __) => const Divider(),
        itemBuilder: (context, i) => ListTile(
          leading: const Icon(Icons.verified_user),
          title: Text(sections[i]),
          trailing: const Icon(Icons.chevron_right),
        ),
      ),
    );
  }
}
