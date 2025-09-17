import 'dart:io';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:myapp/database_helper.dart';
import 'package:myapp/farm_data.dart';

class DataEntryScreen extends StatefulWidget {
  final String imagePath;

  DataEntryScreen({required this.imagePath});

  @override
  _DataEntryScreenState createState() => _DataEntryScreenState();
}

class _DataEntryScreenState extends State<DataEntryScreen> {
  final _formKey = GlobalKey<FormState>();
  final _farmerIdController = TextEditingController();
  final _batchIdController = TextEditingController();

  Future<void> _saveFarmData() async {
    if (_formKey.currentState!.validate()) {
      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
      FarmData farmData = FarmData(
        imagePath: widget.imagePath,
        farmerId: _farmerIdController.text,
        batchId: _batchIdController.text,
        latitude: position.latitude,
        longitude: position.longitude,
        timestamp: DateTime.now(),
      );
      await DatabaseHelper.instance.insertFarmData(farmData);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Enter Farm Details'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Image.file(File(widget.imagePath)),
              TextFormField(
                controller: _farmerIdController,
                decoration: InputDecoration(labelText: 'Farmer ID'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a Farmer ID';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: _batchIdController,
                decoration: InputDecoration(labelText: 'Batch ID'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a Batch ID';
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saveFarmData,
                child: Text('Save'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
