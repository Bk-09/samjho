import 'dart:io';

/// Step 0 skeleton: counts synthetic cases and exits 0.
/// Real scoring (extraction vs ground truth) arrives with Step 1 and Step 7.
void main() {
  final dir = Directory('eval/synthetic');
  final cases = dir.existsSync()
      ? dir.listSync().whereType<File>().where((f) => f.path.endsWith('.json'))
      : const <File>[];
  stdout.writeln('synthetic cases: ${cases.length}');
}
