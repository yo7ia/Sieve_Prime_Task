import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:prime_sieve_task/app.dart';

import 'core/utils/notification_helper.dart';
import 'core/utils/secure_storage.dart';
import 'features/auth/data/auth_repository.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await NotificationService().init();
  await StorageService().init();
  final authRepository = AuthRepository();

  runApp(RepositoryProvider.value(value: authRepository, child: const App()));
}
