import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as sb;
import 'package:hive_flutter/hive_flutter.dart';

// Importa tus configuraciones y rutas
import 'package:crm_project/core/config/app_constants.dart';
import 'package:crm_project/routes/app_router.dart';
import 'package:crm_project/core/providers/supabase_client_provider.dart';

Future<void> main() async {
  // Asegura la inicialización de los bindings antes de cualquier llamada async
  WidgetsFlutterBinding.ensureInitialized();

  // 1️⃣ Inicializa Hive (necesario para almacenar la sesión local de Supabase)
  await Hive.initFlutter();

  // 2️⃣ Inicializa Supabase con soporte para almacenamiento local persistente
  await sb.Supabase.initialize(
    url: AppConstants.supabaseUrl,
    anonKey: AppConstants.supabaseAnonKey,
  );

  // 3️⃣ Ejecuta la app dentro del ProviderScope de Riverpod
  runApp(const ProviderScope(child: CrmApp()));
}

class CrmApp extends ConsumerWidget {
  const CrmApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Observa el routerProvider para obtener la configuración de GoRouter
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'CRM Project (Flutter + Supabase)',
      debugShowCheckedModeBanner: false,

      // 🎨 Tema corporativo y limpio
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        brightness: Brightness.light,
        useMaterial3: true,
        fontFamily: 'Poppins',
      ),

      // 4️⃣ Configuración del router (GoRouter)
      routerConfig: router,
    );
  }
}
