import 'dart:io';

void main() {
  
  List<List<String>> seats = List.generate(
    5,
    (i) => List.filled(5, 'E'),
  );

  Map<String, Map<String, String>> bookings = {};

  print('Welcome To Our Theater');

  while (true) {
    print('\npress 1 to book new seat');
    print('press 2 to show the theater seats');
    print('press 3 to show users data');
    print('press 4 to exit');

    stdout.write('input => ');
    String? choice = stdin.readLineSync();

    if (choice == '1') {
      stdout.write('Enter row (1-5) or exit to quit: ');
      String? rowInput = stdin.readLineSync();

      if (rowInput == null) continue;

      if (rowInput.toLowerCase() == 'exit') {
        continue;
      }

      int? row = int.tryParse(rowInput);

      if (row == null  row < 1  row > 5) {
        print('Invalid row!');
        continue;
      }

      stdout.write('Enter column (1-5): ');
      String? colInput = stdin.readLineSync();

      int? col = int.tryParse(colInput ?? '');

      if (col == null  col < 1  col > 5) {
        print('Invalid column!');
        continue;
      }
      int r = row - 1;
      int c = col - 1;

      if (seats[r][c] == 'B') {
        print('Sorry! This seat is already booked.');
        continue;
      }

      stdout.write('Enter your name: ');
      String name = stdin.readLineSync() ?? '';

      stdout.write('Enter your phone number: ');
      String phone = stdin.readLineSync() ?? '';

      seats[r][c] = 'B';
      String seatPosition = '$row,$col';

      bookings[seatPosition] = {
        'name': name,
        'phone': phone,
      };

      print('Seat booked successfully!');
    }

    else if (choice == '2') {
      print('\nTheater Seats:');

      for (int i = 0; i < 5; i++) {
        for (int j = 0; j < 5; j++) {
          stdout.write('${seats[i][j]} ');
        }
        print('');
      }
    }

    else if (choice == '3') {
      print('\nUsers Booking Details:');

      if (bookings.isEmpty) {
        print('No bookings yet.');
      } else {
        bookings.forEach((seat, user) {
          print(
            'Seat $seat: ${user['name']} - ${user['phone']}',
          );
        });
      }
    }

    else if (choice == '4') {
      print('Thank you for using our theater!');
      break;
    }

    else {
      print('Invalid choice! Please choose from 1 to 4.');
    }
  }
}
