import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/app_theme.dart';
import 'providers/auth_provider.dart';
import 'providers/transaction_provider.dart';
import 'routes/app_routes.dart';

void main() {
  runApp(const OMPayApp());
}

class OMPayApp extends StatelessWidget {
  const OMPayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => TransactionProvider()),
      ],
      child: MaterialApp(
        title: 'OM PAY',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.theme(),
        initialRoute: '/',
        routes: AppRoutes.routes,
      ),
    );
  }
}
