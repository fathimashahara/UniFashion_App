import 'package:flutter/material.dart';

/// A global key for the root ScaffoldMessenger.
/// Snackbars shown via this key persist across page navigation.
final GlobalKey<ScaffoldMessengerState> rootScaffoldMessengerKey =
    GlobalKey<ScaffoldMessengerState>();