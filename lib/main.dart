import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'pages/simple_job_detail_page.dart';
import 'pages/extended_job_detail_page.dart';

void main() {
  runApp(const JobUiDemoApp());
}

class JobUiDemoApp extends StatelessWidget {
  const JobUiDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData base = ThemeData.light(useMaterial3: true);
    return MaterialApp(
      title: 'Job UI Demo',
      debugShowCheckedModeBanner: false,
      theme: base.copyWith(
        textTheme: GoogleFonts.poppinsTextTheme(base.textTheme).apply(
          bodyColor: const Color(0xFF1E1E1E),
          displayColor: const Color(0xFF1E1E1E),
        ),
        scaffoldBackgroundColor: const Color(0xFFF7F7F7),
        colorScheme: base.colorScheme.copyWith(
          primary: const Color(0xFF111111),
          secondary: const Color(0xFF2E68FF),
        ),
      ),
      home: const DemoHomePage(),
      routes: {
        SimpleJobDetailPage.route: (_) => const SimpleJobDetailPage(),
        ExtendedJobDetailPage.route: (_) => const ExtendedJobDetailPage(),
      },
    );
  }
}

class DemoHomePage extends StatelessWidget {
  const DemoHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Job UI Demo'),
        centerTitle: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, SimpleJobDetailPage.route),
              child: const Text('Open Simple Job Detail'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, ExtendedJobDetailPage.route),
              child: const Text('Open Extended Job Detail'),
            ),
          ],
        ),
      ),
    );
  }
}
