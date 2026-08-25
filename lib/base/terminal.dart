import 'dart:io';
import 'dart:math';

void printTable(List<List<String>> table) {
  if (table.isEmpty) return;

  // Calculate the maximum width of each column
  final columnWidths = List<int>.filled(table[0].length, 0);
  for (final row in table) {
    for (var i = 0; i < row.length; i++) {
      columnWidths[i] = max(columnWidths[i], row[i].length);
    }
  }

  // Print the table with proper formatting
  for (final row in table) {
    for (var i = 0; i < row.length; i++) {
      final cell = row[i];
      final padding = ' ' * (columnWidths[i] - cell.length);
      stdout.write('$cell$padding\t');
    }
    stdout.writeln();
  }
}
