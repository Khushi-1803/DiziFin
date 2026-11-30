import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:dizifin/main.dart';
import 'package:dizifin/screens/about_us_screen.dart';
import 'package:dizifin/screens/privacy_policy_screen.dart';
import 'package:dizifin/screens/return_refund_policy_screen.dart';
import 'package:dizifin/screens/terms_conditions_screen.dart';
import 'package:dizifin/screens/faq_screen.dart';
import 'package:dizifin/screens/prepaid_screen.dart';
import 'package:dizifin/screens/recharge_plans_screen.dart';
import 'package:dizifin/screens/help_support_screen.dart';
import 'package:dizifin/screens/profile_menu_screen.dart';
import 'package:dizifin/screens/margin_surcharge_screen.dart';
import 'package:dizifin/widgets/feedback_dialog.dart';

void main() {
  testWidgets('DiziFin app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const DiziFinApp());
    expect(find.text('Hi, User 👋'), findsOneWidget);
    expect(find.text('Recharge & Bill Payment'), findsOneWidget);
    expect(find.text('Prepaid'), findsOneWidget);
    expect(find.text('DTH'), findsOneWidget);
    expect(find.text('WhatsApp Us'), findsOneWidget);
    expect(find.text('Call Support'), findsOneWidget);
    expect(find.text('Fast, Secure & Reliable Digital Payments'), findsOneWidget);
    expect(find.text('Kashishindia Private Limited'), findsNothing);
  });

  testWidgets('About Us screen renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: AboutUsScreen(),
      ),
    );
    expect(find.text('About Us'), findsOneWidget);
    expect(find.text('History of DiziFin'), findsOneWidget);
  });

  testWidgets('Privacy Policy screen renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: PrivacyPolicyScreen(),
      ),
    );
    expect(find.text('Privacy Policy'), findsOneWidget);
    expect(find.text('Definitions'), findsOneWidget);
  });

  testWidgets('Return & Refund Policy screen renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: ReturnRefundPolicyScreen(),
      ),
    );
    expect(find.text('Return, Refund & Cancellation Policy'), findsOneWidget);
    expect(find.text('1. Eligibility for Refunds'), findsOneWidget);
  });

  testWidgets('Terms & Conditions screen renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: TermsConditionsScreen(),
      ),
    );
    expect(find.text('Terms & Conditions'), findsOneWidget);
    expect(find.text('1. About the Platform'), findsOneWidget);
  });

  testWidgets('FAQ screen renders correctly and handles interactions', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: FaqScreen(),
      ),
    );
    expect(find.text('FAQs'), findsOneWidget);
    expect(find.text('Categories'), findsOneWidget);
    expect(find.text('Prepaid'), findsOneWidget);
    expect(find.text('DTH'), findsOneWidget);
    expect(find.text('Prepaid - Process'), findsOneWidget);
    expect(find.text('Step 1: Open App'), findsOneWidget);

    // Switch to DTH
    await tester.tap(find.text('DTH'));
    await tester.pumpAndSettle();
    expect(find.text('DTH - Process'), findsOneWidget);
    expect(find.text('Step 1: Go to Wallet'), findsOneWidget);

    // Toggle collapse
    await tester.tap(find.byIcon(Icons.keyboard_arrow_up_rounded));
    await tester.pumpAndSettle();
    expect(find.text('DTH - Process'), findsNothing);
    expect(find.text('Prepaid'), findsNothing);

    // Toggle expand
    await tester.tap(find.byIcon(Icons.keyboard_arrow_down_rounded));
    await tester.pumpAndSettle();
    expect(find.text('DTH - Process'), findsOneWidget);
    expect(find.text('Prepaid'), findsOneWidget);
  });

  testWidgets('FeedbackDialog renders and validates properly', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: FeedbackDialog(),
        ),
      ),
    );

    expect(find.text('Send feedback'), findsOneWidget);
    expect(find.text('Help us improve your experience'), findsOneWidget);
    expect(find.text('Your feedback'), findsOneWidget);
    expect(find.text('0/500'), findsOneWidget);
    expect(find.text('Cancel'), findsOneWidget);
    expect(find.text('Submit'), findsOneWidget);

    // Try submit empty
    await tester.tap(find.text('Submit'));
    await tester.pumpAndSettle();
    expect(find.text('Please enter your feedback before submitting'), findsOneWidget);

    // Enter text
    await tester.enterText(find.byType(TextField), 'Great experience!');
    await tester.pumpAndSettle();
    expect(find.text('17/500'), findsOneWidget);
    expect(find.text('Please enter your feedback before submitting'), findsNothing);
  });

  testWidgets('PrepaidScreen shows all 3 fields immediately and navigates on Continue', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: PrepaidScreen(),
      ),
    );

    // All three fields and Continue button visible immediately
    expect(find.text('Prepaid'), findsOneWidget);
    expect(find.text('Secured By '), findsOneWidget);
    expect(find.text('Enter 10 digit mobile number'), findsOneWidget);
    expect(find.text('Select Operator'), findsOneWidget);
    expect(find.text('Select Circle'), findsOneWidget);
    expect(find.text('Continue'), findsOneWidget);

    // Continue disabled initially
    ElevatedButton continueBtn = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
    expect(continueBtn.onPressed, isNull);

    // Enter any 10-digit number
    await tester.enterText(find.byType(TextField), '1234567890');
    await tester.pumpAndSettle();
    expect(find.text('Mobile Number'), findsOneWidget);

    // Still disabled without operator & circle
    continueBtn = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
    expect(continueBtn.onPressed, isNull);

    // Select Operator
    await tester.tap(find.text('Select Operator'));
    await tester.pumpAndSettle();
    expect(find.text('Search Operator...'), findsOneWidget);
    await tester.tap(find.text('Airtel'));
    await tester.pumpAndSettle();

    // Still disabled without circle
    continueBtn = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
    expect(continueBtn.onPressed, isNull);

    // Select Circle
    await tester.tap(find.text('Select Circle'));
    await tester.pumpAndSettle();
    expect(find.text('Search Circle...'), findsOneWidget);
    await tester.tap(find.text('Delhi'));
    await tester.pumpAndSettle();

    // Now Continue is enabled
    continueBtn = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
    expect(continueBtn.onPressed, isNotNull);

    // Tap Continue -> navigates to RechargePlansScreen
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Airtel'), findsOneWidget);
    expect(find.text('1234567890'), findsOneWidget);
    expect(find.text('Delhi • Prepaid'), findsOneWidget);
  });

  testWidgets('RechargePlansScreen renders and filters correctly', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: RechargePlansScreen(
          mobileNumber: '6523568565',
          operator: 'Airtel',
          circle: 'Uttar Pradesh West',
        ),
      ),
    );

    expect(find.text('Airtel'), findsOneWidget);
    expect(find.text('6523568565'), findsOneWidget);
    expect(find.text('Uttar Pradesh West • Prepaid'), findsOneWidget);
    expect(find.text('Search By Amount (e.g. 299)...'), findsOneWidget);
    expect(find.text('Unlimited 5G'), findsOneWidget);
    expect(find.text('Recommended Packs'), findsOneWidget);

    // Search amount '279'
    await tester.enterText(find.byType(TextField), '279');
    await tester.pumpAndSettle();
    expect(find.text('₹279'), findsWidgets);

    // Clear search
    await tester.enterText(find.byType(TextField), '');
    await tester.pumpAndSettle();

    // Switch category
    await tester.tap(find.text('Top Data Packs'));
    await tester.pumpAndSettle();
    expect(find.text('₹49'), findsOneWidget);
    expect(find.text('₹100'), findsOneWidget);
  });

  testWidgets('RechargePlansScreen quick filter hides category tabs and resets properly', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: RechargePlansScreen(
          mobileNumber: '6523568565',
          operator: 'Airtel',
          circle: 'Uttar Pradesh West',
        ),
      ),
    );

    // Initial state: category tabs visible, no Active Filter
    expect(find.text('Recommended Packs'), findsOneWidget);
    expect(find.text('Active Filter: '), findsNothing);
    expect(find.text('Reset'), findsNothing);

    // Tap quick filter '28 days'
    await tester.tap(find.text('28 days'));
    await tester.pumpAndSettle();

    // Quick filter selected: category tabs hidden, Active Filter & Reset displayed
    expect(find.text('Recommended Packs'), findsNothing);
    expect(find.text('Active Filter: '), findsOneWidget);
    expect(find.text('28 days'), findsWidgets);
    expect(find.text('Reset'), findsOneWidget);

    // 28 days plans should show (e.g. ₹200), non-28 days plans filtered out
    expect(find.text('₹200'), findsWidgets);
    // Non-28 days plans should be filtered out
    expect(find.text('₹49'), findsNothing);
    expect(find.text('₹100'), findsNothing);

    // Tap Reset
    await tester.tap(find.text('Reset'));
    await tester.pumpAndSettle();

    // Restored state: category tabs visible, Active Filter hidden
    expect(find.text('Active Filter: '), findsNothing);
    expect(find.text('Recommended Packs'), findsOneWidget);
    expect(find.text('Airtel'), findsOneWidget);
    expect(find.text('6523568565'), findsOneWidget);
  });

  testWidgets('HelpSupportScreen displays updated official contact details', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: HelpSupportScreen(),
      ),
    );

    expect(find.text('Help & Support'), findsOneWidget);
    expect(find.text('Email Support'), findsOneWidget);
    expect(find.text('info@dizipay.in'), findsOneWidget);
    expect(find.textContaining('LG58, Aditya Complex, Pallavpuram, Phase-1, Modipuram, Meerut, UP – 250110.'), findsOneWidget);
    expect(find.textContaining('LG57, Aditya Complex, Pallavpuram, Phase-1, Modipuram, Meerut, UP – 250110.'), findsOneWidget);
    expect(find.text('Monday – Saturday: 9:00 AM – 7:00 PM (IST)'), findsOneWidget);
    expect(find.text('Explore DiziPay'), findsOneWidget);
    expect(find.text('Follow Us'), findsNothing);
    expect(find.text('YouTube'), findsNothing);
    expect(find.text('Instagram'), findsNothing);
    expect(find.text('Facebook'), findsNothing);
  });

  testWidgets('ProfileMenuScreen shortcuts open Help, Reset PIN, and Commission', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: ProfileMenuScreen(),
      ),
    );

    // 1. Tap Reset PIN -> opens Reset MPIN bottom sheet
    await tester.tap(find.text('Reset PIN'));
    await tester.pumpAndSettle();
    expect(find.text('Reset MPIN'), findsOneWidget);
    expect(find.text('Enter new MPIN to receive OTP'), findsOneWidget);
    expect(find.text('Enter 4-digit new MPIN'), findsOneWidget);
    expect(find.text('Send OTP'), findsOneWidget);
    expect(find.text('Cancel'), findsOneWidget);

    // Validate empty MPIN
    await tester.tap(find.text('Send OTP'));
    await tester.pumpAndSettle();
    expect(find.text('Please enter a valid 4-digit MPIN'), findsOneWidget);

    // Tap Cancel closes bottom sheet
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Reset MPIN'), findsNothing);

    // 2. Tap Commission -> opens Margin & Surcharge Rates
    await tester.tap(find.text('Commission'));
    await tester.pumpAndSettle();
    expect(find.text('Margin & Surcharge Rates'), findsOneWidget);
    expect(find.text('Margin (Earned Profit)'), findsOneWidget);
    expect(find.text('Surcharge (Extra Fee)'), findsOneWidget);
    expect(find.text('Prepaid'), findsOneWidget);
    expect(find.text('DTH'), findsOneWidget);

    // Back to Menu
    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();

    // 3. Tap Help -> opens Help & Support
    await tester.tap(find.text('Help'));
    await tester.pumpAndSettle();
    expect(find.text('Help & Support'), findsOneWidget);
    expect(find.text('info@dizipay.in'), findsOneWidget);
  });

  testWidgets('MarginSurchargeScreen expands categories on tap', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: MarginSurchargeScreen(),
      ),
    );

    expect(find.text('Margin & Surcharge Rates'), findsOneWidget);
    expect(find.text('* Tap any category to view live rates.'), findsOneWidget);
    expect(find.text('Prepaid'), findsOneWidget);
    expect(find.text('Jio Live'), findsOneWidget);

    await tester.tap(find.text('Prepaid'));
    await tester.pumpAndSettle();
    expect(
      find.text('Live margin & surcharge rates for Prepaid require an active server connection.'),
      findsOneWidget,
    );
  });
}
