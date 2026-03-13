import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';
import 'dart:developer' as developer;
import 'qr_scanner_screen.dart';

/// Finish Class Screen - After Class Reflection
class FinishClassScreen extends StatefulWidget {
  const FinishClassScreen({Key? key}) : super(key: key);

  @override
  State<FinishClassScreen> createState() => _FinishClassScreenState();
}

class _FinishClassScreenState extends State<FinishClassScreen> {
  final _learningReflectionController = TextEditingController();
  final _feedbackController = TextEditingController();

  String? _gpsLocation;
  String? _qrResult;
  bool _isLoadingGPS = false;
  bool _isLoadingQR = false;

  @override
  void dispose() {
    _learningReflectionController.dispose();
    _feedbackController.dispose();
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

  /// Validate and submit reflection data
  void _submitReflection() {
    // Validation
    if (_learningReflectionController.text.trim().isEmpty) {
      _showSnackBar('Please enter what you learned today', Colors.orange);
      return;
    }
    if (_feedbackController.text.trim().isEmpty) {
      _showSnackBar('Please provide feedback about the class', Colors.orange);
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

    // Collect reflection data
    final reflectionData = {
      'timestamp': DateFormat('yyyy-MM-dd HH:mm:ss').format(DateTime.now()),
      'learningReflection': _learningReflectionController.text.trim(),
      'feedback': _feedbackController.text.trim(),
      'gpsLocation': _gpsLocation,
      'qrCode': _qrResult,
    };

    // Print to console
    developer.log('REFLECTION DATA SUBMITTED:');
    developer.log('========================');
    reflectionData.forEach((key, value) {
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
        title: const Text('Reflection Submitted'),
        content: const Text('Your learning reflection has been recorded.'),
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
        title: const Text('Finish Class'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Learning Reflection Card
              _buildCard(
                title: 'What I Learned Today',
                child: TextField(
                  controller: _learningReflectionController,
                  decoration: InputDecoration(
                    hintText: 'Describe what you learned in this class...',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    prefixIcon: const Icon(Icons.lightbulb_outline),
                  ),
                  maxLines: 4,
                ),
              ),
              const SizedBox(height: 16),

              // Feedback Card
              _buildCard(
                title: 'Feedback About the Class',
                child: TextField(
                  controller: _feedbackController,
                  decoration: InputDecoration(
                    hintText: 'Share your feedback about the class...',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    prefixIcon: const Icon(Icons.message),
                  ),
                  maxLines: 4,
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
                onPressed: _submitReflection,
                icon: const Icon(Icons.check),
                label: const Text('Submit Reflection'),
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
