import 'package:drift/wasm.dart';

/// Entry point for the web database worker.
///
/// Compile with:
///   dart compile js -O2 -o web/drift_worker.js web/drift_worker.dart
void main() => WasmDatabase.workerMainForOpen();
