import 'package:flutter/material.dart';
import '../widgets/custom_appbar.dart';
import '../widgets/custom_button.dart';
import '../core/app_theme.dart';

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key});

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  bool _isScanning = false;
  bool _showResult = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Plant Scanner',
        showBackButton: false,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              Container(
                height: 300,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppTheme.surface,
                  borderRadius: BorderRadius.circular(16.0),
                  border: Border.all(
                    color: AppTheme.primaryLight,
                    width: 2,
                  ),
                ),
                child: _isScanning
                    ? _buildScanningAnimation()
                    : _buildPlaceholder(),
              ),
              const SizedBox(height: 24),
              CustomButton(
                text: 'Take Photo',
                onPressed: _handleCapture,
              ),
              const SizedBox(height: 12),
              CustomButton(
                text: 'Upload from Gallery',
                onPressed: _handleUpload,
                isOutlined: true,
              ),
              const SizedBox(height: 32),
              if (_showResult) _buildResult(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.camera_alt_outlined,
          size: 80,
          color: AppTheme.primaryLight,
        ),
        const SizedBox(height: 16),
        Text(
          'Take a photo or upload an image',
          style: TextStyle(color: AppTheme.textSecondary),
        ),
      ],
    );
  }

  Widget _buildScanningAnimation() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(color: AppTheme.primary),
          const SizedBox(height: 16),
          Text(
            'Analyzing plant...',
            style: TextStyle(color: AppTheme.textSecondary),
          ),
        ],
      ),
    );
  }

  Widget _buildResult() {
    return Card(
      color: AppTheme.primary.withOpacity(0.05),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const Icon(
              Icons.info_outline,
              size: 48,
              color: AppTheme.primary,
            ),
            const SizedBox(height: 16),
            const Text(
              'Unknown Plant',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Confidence: 0%',
              style: TextStyle(color: AppTheme.textSecondary),
            ),
            const SizedBox(height: 16),
            Text(
              'AI plant identification will be available in future updates.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppTheme.textSecondary,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleCapture() async {
    setState(() {
      _isScanning = true;
      _showResult = false;
    });

    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isScanning = false;
      _showResult = true;
    });
  }

  Future<void> _handleUpload() async {
    setState(() {
      _isScanning = true;
      _showResult = false;
    });

    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _isScanning = false;
      _showResult = true;
    });
  }
}
