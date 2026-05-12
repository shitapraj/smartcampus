import 'dart:io';
import 'lib/scripts/firebase_database_setup.dart';
import 'lib/utils/logger.dart';

/// Simple command-line script to setup Firebase database
/// Run this with: dart setup_database.dart
Future<void> main() async {
  Logger.info('🚀 Smart Campus Map - Firebase Database Setup');
  Logger.info('================================================');
  Logger.info('');
  Logger.info('This script will create and populate your Firebase database with:');
  Logger.info('• Campus buildings and locations');
  Logger.info('• Points of Interest (POIs)');
  Logger.info('• Navigation routes and waypoints');
  Logger.info('• QR code mappings for indoor navigation');
  Logger.info('');
  
  stdout.write('Do you want to proceed? (y/n): ');
  final input = stdin.readLineSync();
  
  if (input?.toLowerCase() != 'y' && input?.toLowerCase() != 'yes') {
    Logger.info('Database setup cancelled.');
    return;
  }
  
  Logger.info('');
  Logger.info('🔥 Starting Firebase database setup...');
  Logger.info('');
  
  try {
    await FirebaseDatabaseSetup.setupCampusDatabase();
    await FirebaseDatabaseSetup.verifyDatabaseSetup();
    
    Logger.info('');
    Logger.info('🎉 SUCCESS! Your Firebase database has been created and populated!');
    Logger.info('');
    Logger.info('📊 Database Summary:');
    Logger.info('• Buildings: Campus buildings with locations and details');
    Logger.info('• Location Points: Indoor navigation points with QR codes');
    Logger.info('• POIs: Points of Interest like cafeteria, parking, services');
    Logger.info('• Routes: Navigation paths between locations');
    Logger.info('');
    Logger.info('📱 Your Smart Campus Map app is now ready to use with live data!');
    Logger.info('');
    Logger.info('🔗 Firebase Console: https://console.firebase.google.com/');
    Logger.info('   View and manage your database online');
    
  } catch (e) {
    Logger.info('');
    Logger.error('❌ ERROR: Database setup failed!');
    Logger.error('Error details: $e', e);
    Logger.info('');
    Logger.info('🔧 Troubleshooting:');
    Logger.info('1. Check your internet connection');
    Logger.info('2. Verify Firebase API key is correct');
    Logger.info('3. Ensure Firebase project is properly configured');
    Logger.info('4. Check Firebase Console for any restrictions');
    
    exit(1);
  }
}
