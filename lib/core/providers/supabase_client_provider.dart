import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as sb; // Se añade el alias 'sb'
// Importamos Hive para asegurar que las clases de Supabase se resuelvan (HiveLocalStorage)
import 'package:hive_flutter/hive_flutter.dart'; 
import 'package:crm_project/core/config/app_constants.dart';

// Este proveedor ahora asume que Supabase ya fue inicializado en main.dart.

// 1. Proveedor del Cliente Supabase (Síncrono)
// Devuelve la instancia ya inicializada globalmente.
final supabaseClientProvider = Provider<sb.SupabaseClient>((ref) { // Se usa sb.SupabaseClient
  // Devolvemos la instancia ya inicializada globalmente.
  // Es síncrono porque main() garantiza que ya se llamó a initialize().
  return sb.Supabase.instance.client; // Se usa sb.Supabase
});

// 2. Proveedor para acceder al módulo de autenticación (Auth)
final supabaseAuthProvider = Provider<sb.GoTrueClient>((ref) { // Se usa sb.GoTrueClient
  return ref.watch(supabaseClientProvider).auth;
});
