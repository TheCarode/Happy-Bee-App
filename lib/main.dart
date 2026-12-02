import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart' show FirebaseAuth;
import 'package:provider/provider.dart';
import 'firebase_options.dart';
import 'theme/app_theme.dart';
import 'providers/app_providers.dart';
import 'screens/welcome_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/child_profile_screen.dart';
import 'screens/brushing_session_screen.dart';
import 'screens/brushing_start_screen.dart';
import 'screens/brushing_history_screen.dart';
import 'screens/parent_dashboard_screen.dart';
import 'models/child_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Firebase Auth mantiene la sesión en el dispositivo; la restauramos
  // antes de dibujar la app para no mostrar el menú de inicio.
  final authProvider = AuthProvider();
  final bool haySesion = FirebaseAuth.instance.currentUser != null;
  if (haySesion) {
    await authProvider.restoreSession();
  }

  runApp(
    HappyBeeApp(
      authProvider: authProvider,
      initialRoute: haySesion ? '/parent-dashboard' : '/',
    ),
  );
}

class HappyBeeApp extends StatelessWidget {
  const HappyBeeApp({
    super.key,
    required this.authProvider,
    required this.initialRoute,
  });

  final AuthProvider authProvider;
  final String initialRoute;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: authProvider),
        ChangeNotifierProvider(create: (_) => ChildProvider()),
        ChangeNotifierProvider(create: (_) => BrushingSessionProvider()),
      ],
      child: MaterialApp(
        title: 'HappyBee',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        initialRoute: initialRoute,
        routes: {
          '/': (context) => const WelcomeScreen(),
          '/login': (context) => const LoginScreen(),
          '/register': (context) => const RegisterScreen(),
          '/child-profile': (context) => const ChildProfileScreen(),
          '/brushing-start': (context) => BrushingStartScreen(
                child: ModalRoute.of(context)?.settings.arguments as ChildModel?,
              ),
          '/brushing-session': (context) => BrushingSessionScreen(
                child: ModalRoute.of(context)?.settings.arguments as ChildModel?,
              ),
          '/brushing-history': (context) => BrushingHistoryScreen(
                child: ModalRoute.of(context)?.settings.arguments as ChildModel?,
              ),
          '/parent-dashboard': (context) => const ParentDashboardScreen(),
        },
      ),
    );
  }
}
