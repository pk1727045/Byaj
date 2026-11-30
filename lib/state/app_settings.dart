/// App-wide settings that are not per-loan.
///
/// These are persisted as a single JSON document rather than in a database
/// table: the loan schema was frozen at Milestone 3 and adding a settings table
/// would be a schema migration, and the approved dependency list contains no
/// preferences package. `flutter_secure_storage` is already a dependency for the
/// PIN, so the same encrypted store holds this small document.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Selected UI language. `null` follows the system locale.
///
/// Replaced by the persisted settings controller in Milestone 6; kept as a
/// provider from the start so no widget has to change when persistence lands.
final appLocaleProvider = StateProvider<Locale?>((ref) => null);
