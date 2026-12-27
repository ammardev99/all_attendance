// lib/core/utils/uuid_gen.dart
import 'package:uuid/uuid.dart';

const _uuid = Uuid();

/// Returns a new UUID v4. Used as primary key on every insert.
String newId() => _uuid.v4();