import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:sparkleforge/theme.dart';
import 'package:sparkleforge/services/game_service.dart';
import 'package:sparkleforge/services/reward_service.dart';
import 'package:sparkleforge/services/achievement_service.dart';
import 'package:sparkleforge/services/customization_service.dart';
import 'package:sparkleforge/screens/splash_screen.dart';
import 'package:sparkleforge/services/ad_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    systemNavigationBarColor: GameColors.background,
    systemNavigationBarIconBrightness: Brightness.light,
  ));
  // Initialize ads (mobile uses Google Mobile Ads, web is a safe no-op)
  await AdService.instance.initialize();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => GameService()..initialize()),
        ChangeNotifierProxyProvider<GameService, RewardService>(
          create: (context) => RewardService(context.read<GameService>())..initialize(),
          update: (context, gameService, previous) => previous ?? RewardService(gameService)..initialize(),
        ),
        ChangeNotifierProxyProvider<GameService, AchievementService>(
          create: (context) => AchievementService(context.read<GameService>())..initialize(),
          update: (context, gameService, previous) => previous ?? AchievementService(gameService)..initialize(),
        ),
        ChangeNotifierProxyProvider<GameService, CustomizationService>(
          create: (context) => CustomizationService(context.read<GameService>())..initialize(),
          update: (context, gameService, previous) => previous ?? CustomizationService(gameService)..initialize(),
        ),
      ],
      child: MaterialApp(
        title: 'Sparkle Forge',
        debugShowCheckedModeBanner: false,
        theme: lightTheme,
        darkTheme: darkTheme,
        themeMode: ThemeMode.light,
        home: const SplashScreen(),
      ),
    );
  }
}
