import 'dart:io';

import '../bot.dart';

void main() async {
  // Everything secret comes from the environment, see .env.example
  final botToken = Platform.environment['BOT_TOKEN'];
  final supabaseUrl = Platform.environment['SUPABASE_URL'] ?? '';
  final supabaseKey = Platform.environment['SUPABASE_ANON_KEY'] ?? '';

  // Validate BOT_TOKEN (required)
  if (botToken == null || botToken.isEmpty) {
    print('❌ Error: BOT_TOKEN environment variable not set');
    print('💡 Usage: export BOT_TOKEN=your_token && dart run lib/bin/knowix_bot.dart');
    exit(1);
  }
  if (supabaseUrl.isEmpty || supabaseKey.isEmpty) {
    print('❌ Error: SUPABASE_URL and SUPABASE_ANON_KEY must be set');
    exit(1);
  }

  // Initialize bot
  final bot = QuizBot(
    botToken,
    supabaseUrl,
    supabaseKey,
  );

  // Graceful shutdown
  ProcessSignal.sigint.watch().listen((signal) async {
    print('\n⚠️  Received SIGINT, shutting down...');
    await bot.stop();
    exit(0);
  });



  // Start bot
  try {
    await bot.start();
    print('✅ Bot successfully started and running...');

    // Keep alive
    await Future<void>.delayed(Duration(days: 365));
  } catch (e, stack) {
    print('❌ Fatal error: $e');
    print(stack);
    exit(1);
  }
}