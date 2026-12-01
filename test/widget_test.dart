import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/main.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/views/home_view.dart';
import 'package:flutter/services.dart';
import 'package:southsea_cinema/repositories/basket_repository.dart';
import 'package:flutter/material.dart';

void main() {
  setUp(() {
    rootBundle.clear();
    BasketRepository.instance.clear();
  });
  group('Movie model tests', () {
    test('creates Movie instance with given properties', () {
      const movie = Movie(
        id: 'spiderman',
        title: 'Spider-Man',
        synopsis: 'A teenager gains spider-like abilities.',
        description: 'Peter Parker becomes Spider-Man.',
        time: '18:00',
        age: '12A',
        price: 5.25,
        imagePath: 'assets/images/spiderman.jpg',
      );

      expect(movie.id, 'spiderman');
      expect(movie.title, 'Spider-Man');
      expect(movie.synopsis, 'A teenager gains spider-like abilities.');
      expect(movie.description, 'Peter Parker becomes Spider-Man.');
      expect(movie.time, '18:00');
      expect(movie.age, '12A');
      expect(movie.price, 5.25);
      expect(movie.imagePath, 'assets/images/spiderman.jpg');
    });

    test(
      'formattedPrice returns price prefixed with pound sign and two decimals',
      () {
        const movie = Movie(
          id: 'alien',
          title: 'Alien',
          synopsis: 'A crew encounters a dangerous alien.',
          description: 'A science fiction horror film.',
          time: '20:00',
          age: '15',
          price: 7,
          imagePath: 'assets/images/alien.jpg',
        );

        expect(movie.formattedPrice, '£7.00');
      },
    );
  });
  group('App smoke tests', () {
    testWidgets('App displays HomeView as home', (WidgetTester tester) async {
      await tester.pumpWidget(const SouthseaCinemaApp());
      expect(find.byType(HomeView), findsOneWidget);
      expect(find.text('Southsea Cinema'), findsOneWidget);
    });

    testWidgets('Displays movie cards with titles and booking buttons',
        (WidgetTester tester) async {
      await tester.pumpWidget(const SouthseaCinemaApp());
      await tester.pumpAndSettle();
      expect(find.text('Batman Begins'), findsOneWidget);
      expect(find.text('Book Now'), findsAtLeastNWidgets(1));
      expect(find.text('Angry Birds'), findsOneWidget);
      expect(find.text('Book Now'), findsAtLeastNWidgets(1));
      await tester.scrollUntilVisible(find.text('Alien Romulus'), 500);
      expect(find.text('Alien Romulus'), findsOneWidget);
      expect(find.text('Book Now'), findsAtLeastNWidgets(1));
    });

    testWidgets('Completes the booking flow using JSON movies',
        (WidgetTester tester) async {
      await tester.pumpWidget(const SouthseaCinemaApp());
      await tester.pumpAndSettle();

      // Open Batman Begins
      await tester.tap(find.text('Book Now').first);
      await tester.pumpAndSettle();

      // Add the first ticket
      await tester.drag(
        find.byType(SingleChildScrollView),
        const Offset(0, -400),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Add to Order'));
      await tester.pumpAndSettle();

      // Return to HomeView using the drawer
      // Return to HomeView using the drawer
      await tester.tap(find.byTooltip('Open navigation menu'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Home'));
      await tester.pumpAndSettle();

      // Open Batman Begins again
      await tester.tap(find.text('Book Now').first);
      await tester.pumpAndSettle();

      // Add another ticket
      await tester.drag(
        find.byType(SingleChildScrollView),
        const Offset(0, -400),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Add to Order'));
      await tester.pumpAndSettle();

      // Open the navigation drawer
      await tester.tap(find.byTooltip('Open navigation menu'));
      await tester.pumpAndSettle();

      // Open My Basket
      await tester.tap(find.text('My Basket'));
      await tester.pumpAndSettle();

      // Check basket contents
      expect(find.text('MY ORDER'), findsOneWidget);
      expect(BasketRepository.instance.getItems().length, 2);

      // Remove one entry
      await tester.tap(find.byIcon(Icons.delete_outline).first);
      await tester.pumpAndSettle();

      expect(BasketRepository.instance.getItems().length, 1);

      // Complete checkout
      await tester.tap(find.text('Update Order'));
      await tester.pumpAndSettle();

      // Check checkout succeeded
      expect(find.text('Your basket is empty'), findsOneWidget);
      expect(
        find.text('Thanks, your tickets have been purchased'),
        findsOneWidget,
      );

      expect(BasketRepository.instance.getItems(), isEmpty);
    });
  });
}
