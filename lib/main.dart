import 'package:flutter/material.dart';
import 'package:lensysapp/auth/loader.dart';
import 'package:lensysapp/auth/login.dart';
import 'package:lensysapp/auth/register.dart';
import 'package:lensysapp/auth/recovery.dart';
import 'package:lensysapp/home/home_app.dart';
import 'package:lensysapp/perfil.dart';
import 'package:lensysapp/custom/appcolors.dart';
import 'package:lensysapp/custom/configurations.dart';
import 'package:provider/provider.dart';
import 'package:lensysapp/evaluacion/providers/empresas.dart';
import 'package:lensysapp/evaluacion/providers/asociados.dart';
import 'package:lensysapp/evaluacion/providers/calificaciones.dart';
import 'package:lensysapp/evaluacion/providers/evaluacion_provider.dart';
import 'package:lensysapp/evaluacion/providers/resultados.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: Configurations.mSupabaseUrl,
    anonKey: Configurations.mSupabaseKey,
  );
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => TextSizeProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => EmpresasProvider()),
        ChangeNotifierProvider(create: (_) => AsociadosProvider()),
        ChangeNotifierProvider(create: (_) => CalificacionesProvider()),
        ChangeNotifierProvider(create: (_) => EvaluacionesProvider()),
        ChangeNotifierProvider(create: (_) => ResultadosDashboardProvider()),
      ],
      child: const LensysApp(),
    ),
  );
}

class LensysApp extends StatelessWidget {
  const LensysApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final textSizeProvider = Provider.of<TextSizeProvider>(context);

    // Obtén la textTheme por defecto y solo ajusta el tamaño
    final baseLight = ThemeData.light();
    final baseDark = ThemeData.dark();

    ThemeData buildTheme(ThemeData base) {
      return base.copyWith(
        primaryColor: AppColors.primary,
        textTheme: base.textTheme.copyWith(
          bodyLarge: base.textTheme.bodyLarge?.copyWith(fontSize: textSizeProvider.fontSize),
          bodyMedium: base.textTheme.bodyMedium?.copyWith(fontSize: textSizeProvider.fontSize),
          bodySmall: base.textTheme.bodySmall?.copyWith(fontSize: textSizeProvider.fontSize - 1),
          titleMedium: base.textTheme.titleMedium
              ?.copyWith(fontSize: textSizeProvider.fontSize + 2, fontWeight: FontWeight.bold),
        ),
        appBarTheme: base.appBarTheme.copyWith(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          titleTextStyle: base.textTheme.titleMedium?.copyWith(
            fontSize: textSizeProvider.fontSize + 2,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      );
    }

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LensysApp',
      theme: buildTheme(baseLight),
      darkTheme: buildTheme(baseDark),
      themeMode: themeProvider.isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: const LoaderScreen(),
      routes: {
        '/loader': (_) => const LoaderScreen(),
        '/login': (_) => const Login(),
        '/register': (_) => const RegisterScreen(),
        '/recovery': (_) => const Recovery(),
        '/home': (_) => const HomeScreen(),
      },
    );
  }
}
