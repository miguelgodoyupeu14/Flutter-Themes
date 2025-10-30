import 'package:flutter/material.dart';
import '../theme/custom_colors.dart';
import '../main.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    final passController = TextEditingController();
    final ValueNotifier<String?> error = ValueNotifier(null);
    final ValueNotifier<bool> loading = ValueNotifier(false);
    final theme = Theme.of(context);
    final customColors = theme.extension<CustomColors>();

    final controller = MyThemeController.of(context);
    final isDark = controller?.isDarkMode ?? false;
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32),
            child: Card(
              elevation: 10,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 36),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Icon(isDark ? Icons.dark_mode : Icons.light_mode, color: theme.colorScheme.primary),
                        Switch(
                          value: isDark,
                          onChanged: (value) => controller?.toggleTheme(value),
                        ),
                      ],
                    ),
                    CircleAvatar(
                      radius: 38,
                      backgroundColor: customColors?.brandColor ?? theme.colorScheme.primary,
                      child: const Icon(Icons.person, size: 48, color: Colors.white),
                    ),
                    const SizedBox(height: 18),
                    Text('¡Bienvenido MiguelAngel!', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    Text('Inicia sesión para continuar', style: theme.textTheme.bodyMedium),
                    const SizedBox(height: 28),
                    TextField(
                      controller: emailController,
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.email_outlined),
                        labelText: 'Correo',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                        filled: true,
                        fillColor: theme.colorScheme.surface.withOpacity(0.07),
                      ),
                    ),
                    const SizedBox(height: 18),
                    TextField(
                      controller: passController,
                      obscureText: true,
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.lock_outline),
                        labelText: 'Contraseña',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                        filled: true,
                        fillColor: theme.colorScheme.surface.withOpacity(0.07),
                      ),
                    ),
                    const SizedBox(height: 10),
                    ValueListenableBuilder<String?>(
                      valueListenable: error,
                      builder: (context, value, _) => value == null
                          ? const SizedBox.shrink()
                          : Padding(
                              padding: const EdgeInsets.only(top: 4.0),
                              child: Text(value, style: const TextStyle(color: Colors.red)),
                            ),
                    ),
                    const SizedBox(height: 22),
                    ValueListenableBuilder<bool>(
                      valueListenable: loading,
                      builder: (context, isLoading, _) => SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          ),
                          onPressed: isLoading
                              ? null
                              : () async {
                                  error.value = null;
                                  loading.value = true;
                                  await Future.delayed(const Duration(milliseconds: 900));
                                  const demoUser = 'admin';
                                  const demoPass = '1234';
                                  if (emailController.text == demoUser && passController.text == demoPass) {
                                    Navigator.pushReplacementNamed(context, '/home');
                                  } else {
                                    error.value = 'Usuario o contraseña incorrectos';
                                  }
                                  loading.value = false;
                                },
                          child: Ink(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  customColors?.brandColor ?? theme.colorScheme.primary,
                                  (customColors?.brandColor ?? theme.colorScheme.primary).withOpacity(0.7),
                                ],
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                              ),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Center(
                              child: isLoading
                                  ? const SizedBox(
                                      width: 28,
                                      height: 28,
                                      child: CircularProgressIndicator(strokeWidth: 3, color: Colors.white),
                                    )
                                  : const Text('Iniciar sesión', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    TextButton(
                      onPressed: () {
                        Navigator.pushNamed(context, '/register');
                      },
                      child: const Text('¿No tienes cuenta? Regístrate'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
