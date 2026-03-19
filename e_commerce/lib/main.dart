import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'features/product/data/datasources/product_remote_data_source.dart';
import 'features/product/data/repositories/product_repository_impl.dart';
import 'features/product/domain/usecases/get_products.dart';
import 'features/product/presentation/providers/product_provider.dart';
import 'features/product/presentation/screens/home_screen.dart';
void main() {
  final dataSource = ProductRemoteDataSource();
  final repository = ProductRepositoryImpl(dataSource);
  final getProducts = GetProducts(repository);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ProductProvider(getProducts),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'E-Commerce App',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0D0F1A),
        primaryColor: const Color(0xFF5B5FEF),
      ),
      home: const HomeScreen(),
    );
  }
}