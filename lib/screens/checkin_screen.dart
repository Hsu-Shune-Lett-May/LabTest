import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';
import 'dart:developer' as developer;
import 'qr_scanner_screen.dart';

/// Check-in Screen - Before Class process
class CheckInScreen extends StatefulWidget {
  const CheckInScreen({Key? key}) : super(key: key);

  @override
  State<CheckInScreen> createState() => _CheckInScreenState();
}

class _CheckInScreenState extends State<CheckInScreen> {
  final _previousTopicController = TextEditingController();
  final _expectedTopicController = TextEditingController();

  String? _selectedMood;
  String? _gpsLocation;
  String? _qrResult;
  bool _isLoadingGPS = false;
  bool _isLoadingQR = false;

  final Map<String, String> _moodOptions = {
    '1': '😡 Very negative',
    '2': '🙁 Negative',
    '3': '😐 Neutral',
    '4': '🙂 Positive',
    '5': '😄 Very positive',
  };

  @override
  void dispose() {
    _previousTopicController.dispose();
    _expectedTopicController.dispose();
    super.dispose();
  }

  /// Get GPS location
  Future<void> _getGPSLocation() async {
    setState(() => _isLoadingGPS = true);

    try {
      final permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        final result = await Geolocator.requestPermission();
        if (result == LocationPermission.denied) {
          _showSnackBar('Location permission denied', Colors.red);
          setState(() => _isLoadingGPS = false);
          return;
        }
      }

      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      setState(() {
        _gpsLocation =
            'Lat: ${position.latitude.toStringAsFixed(6)}, Lng: ${position.longitude.toStringAsFixed(6)}';
        _isLoadingGPS = false;
      });

      _showSnackBar('Location captured successfully', Colors.green);
    } catch (e) {
      _showSnackBar('Error getting location: $e', Colors.red);
      setState(() => _isLoadingGPS = false);
    }
  }

  /// Open QR Scanner and get scanned value
  Future<void> _scanQRCode() async {
    setState(() => _isLoadingQR = true);

    try {
      final result = await Navigator.push<String>(
        context,
        MaterialPageRoute(
          builder: (context) => const QRScannerScreen(),
        ),
      );

      if (result != null && result.isNotEmpty) {
        setState(() {
          _qrResult = result;
          _isLoadingQR = false;
        });
        _showSnackBar('QR code scanned successfully', Colors.green);
      } else {
        setState(() => _isLoadingQR = false);
      }
    } catch (e) {
      _showSnackBar('Error scanning QR code: $e', Colors.red);
      setState(() => _isLoadingQR = false);
    }
  }

  /// Validate and submit check-in data
  void _submitCheckIn() {
    // Validation
    if (_previousTopicController.text.trim().isEmpty) {
      _showSnackBar('Please enter previous class topic', Colors.orange);
      return;
    }
    if (_expectedTopicController.text.trim().isEmpty) {
      _showSnackBar('Please enter expected topic', Colors.orange);
      return;
    }
    if (_selectedMood == null) {
      _showSnackBar('Please select your mood', Colors.orange);
      return;
    }
    if (_gpsLocation == null) {
      _showSnackBar('Please capture GPS location', Colors.orange);
      return;
    }
    if (_qrResult == null) {
      _showSnackBar('Please scan QR code', Colors.orange);
      return;
    }

    // Collect check-in data
    final checkInData = {
      'timestamp': DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now()),
      'previousTopic': _previousTopicController.text.trim(),
      'expectedTopic': _expectedTopicController.text.trim(),
      'mood': _selectedMood,
      'gpsLocation': _gpsLocation,
      'qrCode': _qrResult,
    };

    // Print to console
    developer.log('CHECK-IN DATA SUBMITTED:');
    developer.log('========================');
    checkInData.forEach((key, value) {
      developer.log('$key: $value');
    });
    developer.log('========================');

    _showSuccessDialog();
  }

  void _showSnackBar(String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        icon: const Icon(Icons.check_circle, color: Colors.green, size: 64),
        title: const Text('Check-in Successful'),
        content: const Text('Your check-in data has been recorded.'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('Back to Home'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Class Check-in'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Previous Topic Card
              _buildCard(
                title: 'Previous Class Topic',
                child: TextField(
                  controller: _previousTopicController,
                  decoration: InputDecoration(
                    hintText: 'What was discussed in the last class?',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    prefixIcon: const Icon(Icons.subject),
                  ),
                  maxLines: 2,
                ),
              ),
              const SizedBox(height: 16),

              // Expected Topic Card
              _buildCard(
                title: 'Expected Topic Today',
                child: TextField(
                  controller: _expectedTopicController,
                  decoration: InputDecoration(
                    hintText: 'What do you expect to learn today?',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    prefixIcon: const Icon(Icons.lightbulb),
                  ),
                  maxLines: 2,
                ),
              ),
              const SizedBox(height: 16),

              // Mood Selection Card
              _buildCard(
                title: 'Current Mood',
                child: DropdownButtonFormField<String>(
                  value: _selectedMood,
                  decoration: InputDecoration(
                    hintText: 'Select your mood',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    prefixIcon: const Icon(Icons.sentiment_satisfied),
                  ),
                  items: _moodOptions.entries
                      .map((entry) => DropdownMenuItem(
                            value: entry.key,
                            child: Text(entry.value),
                          ))
                      .toList(),
                  onChanged: (value) {
                    setState(() => _selectedMood = value);
                  },
                ),
              ),
              const SizedBox(height: 16),

              // GPS Location Card
              _buildCard(
                title: 'GPS Location',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (_gpsLocation != null) ...[
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.1),
                          border: Border.all(color: Colors.green),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.check_circle, color: Colors.green),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                _gpsLocation!,
                                style: const TextStyle(fontSize: 14),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                    ElevatedButton.icon(
                      onPressed: _isLoadingGPS ? null : _getGPSLocation,
                      icon: _isLoadingGPS
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                              ),
                            )
                          : const Icon(Icons.location_on),
                      label: Text(_isLoadingGPS ? 'Getting Location...' : 'Get GPS Location'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // QR Code Card
              _buildCard(
                title: 'QR Code Scan',
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (_qrResult != null) ...[
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.blue.withOpacity(0.1),
                          border: Border.all(color: Colors.blue),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.qr_code_2, color: Colors.blue),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                _qrResult!,
                                style: const TextStyle(fontSize: 14),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                    ElevatedButton.icon(
                      onPressed: _isLoadingQR ? null : _scanQRCode,
                      icon: _isLoadingQR
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                              ),
                            )
                          : const Icon(Icons.qr_code_scanner),
                      label: Text(_isLoadingQR ? 'Scanning...' : 'Scan QR Code'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.purple,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // Submit Button
              ElevatedButton.icon(
                onPressed: _submitCheckIn,
                icon: const Icon(Icons.check),
                label: const Text('Submit Check-in'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),
              const SizedBox(height: 16),

              // Back Button
              OutlinedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Back'),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  /// Helper widget to build card sections
  Widget _buildCard({required String title, required Widget child}) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
}
