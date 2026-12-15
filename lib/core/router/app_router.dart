import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/catalog/views/catalog_screen.dart';
import '../../features/catalog/views/product_detail_screen.dart';
import '../../features/catalog/models/product_model.dart';
import '../../features/cart/views/cart_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'catalog',
      builder: (BuildContext context, GoRouterState state) {
        return const CatalogScreen();
      },
      routes: [
        GoRoute(
          path: 'product/:id',
          name: 'product_detail',
          builder: (BuildContext context, GoRouterState state) {
            final productId = state.pathParameters['id'] ?? '';
            final initialProduct = state.extra as ProductModel?;
            return ProductDetailScreen(
              productId: productId,
              initialProduct: initialProduct,
            );
          },
        ),
        GoRoute(
          path: 'cart',
          name: 'cart',
          builder: (BuildContext context, GoRouterState state) {
            return const CartScreen();
          },
        ),
      ],
    ),
  ],
);
