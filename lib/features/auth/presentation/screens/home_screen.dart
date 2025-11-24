import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:projet_app/features/tasks/presentation/blocs/bloc/switch_theme_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          // Theme toggle button
          BlocBuilder<SwitchThemeBloc, SwitchThemeState>(
            builder: (context, state) {
              return IconButton(
                icon: Icon(
                  state.themeValue ? Icons.dark_mode : Icons.light_mode,
                ),
                onPressed: () {
                  if (state.themeValue) {
                    // Currently light, switch to dark
                    context.read<SwitchThemeBloc>().add(SwitchDarkThemeEvent());
                  } else {
                    // Currently dark, switch to light
                    context.read<SwitchThemeBloc>().add(SwitchLightThemeEvent());
                  }
                },
              );
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Welcome to the Home Screen'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => context.go('/login'),
              child: const Text('Go to Login'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => context.go('/register'),
              child: const Text('Go to Register'),
            ),
          ],
        ),
      ),
    );
  }
}