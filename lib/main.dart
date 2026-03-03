import 'package:flutter/material.dart';
import 'package:multivendorsapp/core/app/app_initializer.dart';
import 'package:multivendorsapp/core/app/app_runner.dart';
import 'package:multivendorsapp/core/app/env.dart';

void main() async {
  await AppInitializer.init(env: Environment.dev);
  runApp(const AppRunner());
}
