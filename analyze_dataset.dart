import 'dart:io';
import 'dart:convert';
import 'dart:math';

void main() async {
  print('🔍 Analyzing Coffee Sales Dataset for Date Issues...');
  print('=' * 60);

  // Read the dataset file
  final file = File('lib/dataset/coffe_sales_dataset.json');

  if (!await file.exists()) {
    print('❌ Dataset file not found!');
    return;
  }

  final contents = await file.readAsString();
  final List<dynamic> data = jsonDecode(contents);

  print('Total records: ${data.length}');

  // Analyze Date fields
  List<int> missingDates = [];
  List<int> emptyDates = [];
  List<String> validDates = [];

  for (int i = 0; i < data.length; i++) {
    final record = data[i] as Map<String, dynamic>;

    if (!record.containsKey('Date')) {
      missingDates.add(i);
    } else if (record['Date'] == null || record['Date'] == '') {
      emptyDates.add(i);
    } else {
      validDates.add(record['Date'].toString());
    }
  }

  print('Records with missing "Date" field: ${missingDates.length}');
  print('Records with empty/null "Date" values: ${emptyDates.length}');
  print('Records with valid dates: ${validDates.length}');

  // Show examples if there are issues
  if (missingDates.isNotEmpty) {
    print('\nFirst 5 records with missing "Date" field:');
    for (int i = 0; i < missingDates.length && i < 5; i++) {
      print('Record ${missingDates[i]}: ${data[missingDates[i]]}');
    }
  }

  if (emptyDates.isNotEmpty) {
    print('\nFirst 5 records with empty "Date" values:');
    for (int i = 0; i < emptyDates.length && i < 5; i++) {
      print('Record ${emptyDates[i]}: ${data[emptyDates[i]]}');
    }
  }

  // Show date range if we have valid dates
  if (validDates.isNotEmpty) {
    final uniqueDates = validDates.toSet().toList()..sort();
    print('\nDate range: ${uniqueDates.first} to ${uniqueDates.last}');
    print('Unique dates: ${uniqueDates.length}');
  }

  // Fix missing dates if any
  if (missingDates.isNotEmpty || emptyDates.isNotEmpty) {
    print(
      '\n🔧 Found ${missingDates.length + emptyDates.length} records with Date issues.',
    );

    if (validDates.isNotEmpty) {
      final uniqueDates = validDates.toSet().toList()..sort();
      final startDate = DateTime.parse(uniqueDates.first);
      final endDate = DateTime.parse(uniqueDates.last);

      print(
        'Generating random dates between ${uniqueDates.first} and ${uniqueDates.last}',
      );

      final random = Random();
      int fixedCount = 0;

      // Fix missing Date fields
      for (int recordIndex in missingDates) {
        final randomDays = random.nextInt(
          endDate.difference(startDate).inDays + 1,
        );
        final randomDate = startDate.add(Duration(days: randomDays));
        final dateString =
            '${randomDate.year.toString().padLeft(4, '0')}-${randomDate.month.toString().padLeft(2, '0')}-${randomDate.day.toString().padLeft(2, '0')}';

        data[recordIndex]['Date'] = dateString;
        print('Added Date "$dateString" to record $recordIndex');
        fixedCount++;
      }

      // Fix empty Date fields
      for (int recordIndex in emptyDates) {
        final randomDays = random.nextInt(
          endDate.difference(startDate).inDays + 1,
        );
        final randomDate = startDate.add(Duration(days: randomDays));
        final dateString =
            '${randomDate.year.toString().padLeft(4, '0')}-${randomDate.month.toString().padLeft(2, '0')}-${randomDate.day.toString().padLeft(2, '0')}';

        data[recordIndex]['Date'] = dateString;
        print('Fixed Date to "$dateString" for record $recordIndex');
        fixedCount++;
      }

      if (fixedCount > 0) {
        // Write back to file
        final encoder = JsonEncoder.withIndent('    ');
        await file.writeAsString(encoder.convert(data));
        print(
          '\n✅ Dataset updated! Fixed $fixedCount records with missing/empty dates.',
        );
      }
    } else {
      print('❌ No valid dates found to determine date range!');
    }
  } else {
    print('\n✅ Dataset looks good! All records have valid Date fields.');
  }
}
