
import 'package:flutter/material.dart';
import 'package:ib_packaging/update_version/version_api.dart';


class UpdateTestScreen extends StatefulWidget {
  const UpdateTestScreen({super.key});

  @override
  State<UpdateTestScreen> createState() =>
      _UpdateTestScreenState();
}

class _UpdateTestScreenState extends State<UpdateTestScreen> {
  bool isChecking = false;
  String result = 'Click the button to check for updates.';

  Future<void> checkUpdate() async {
    setState(() {
      isChecking = true;
      result = 'Checking for updates...';
    });

    try {
      final updateResult = await UpdateService.checkUpdate();

      if (!mounted) return;

      setState(() {
        result = updateResult['updateAvailable'] == true
            ? 'NEW UPDATE AVAILABLE!\n'
            'Version: ${updateResult['version']}\n'
            'APK: ${updateResult['apkUrl']}'
            : 'Your app is already up to date.';
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        result = 'Update check failed:\n$e';
      });
    } finally {
      if (mounted) {
        setState(() {
          isChecking = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('OTA Update Test'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.system_update,
                size: 70,
                color: Colors.teal,
              ),
              const SizedBox(height: 25),

              const Text(
                'Check App Update',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              ElevatedButton.icon(
                onPressed: isChecking ? null : checkUpdate,
                icon: isChecking
                    ? const SizedBox(
                  height: 18,
                  width: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                  ),
                )
                    : const Icon(Icons.refresh),
                label: Text(
                  isChecking ? 'Checking...' : 'Check for Update',
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 25,
                    vertical: 15,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Text(
                  result,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 15),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
