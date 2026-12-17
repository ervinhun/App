import 'package:uuid/uuid.dart';

/// A random (version 4) UUID, for things created on this device. The backend
/// uses UUIDs too, so an item keeps its id once it is uploaded.
String newId() => const Uuid().v4();
