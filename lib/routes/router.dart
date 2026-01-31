import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_practise/pages/home.dart';

final GoRouter router = GoRouter(
  initialLocation: '/',
  errorBuilder: (context, state) => Center(child: Text('Error')),
  routes: [GoRoute(path: '/', builder: (context, state) => Home())],
);
