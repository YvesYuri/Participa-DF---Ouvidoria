import 'dart:convert' show json;

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart' show MapController;
import 'package:http/http.dart' as http show get;
import 'package:latlong2/latlong.dart' show LatLng;
import 'package:ouvidoria/src/models/file_model.dart' show FileModel;
import 'package:ouvidoria/src/models/register_model.dart' show RegisterModel;
import 'package:ouvidoria/src/services/file_picker_service.dart'
    show FilePickerService;
import 'package:ouvidoria/src/services/register_service.dart'
    show RegisterService;
import 'package:uuid/uuid.dart' show Uuid;

class NewRegisterViewModel extends ChangeNotifier {
  final FilePickerService _filePickerService;
  final RegisterService _registerService;

  NewRegisterViewModel(this._filePickerService, this._registerService);

  bool _showAttachmentOptions = false;
  final List<FileModel> _attachedFiles = [];
  final MapController _mapController = MapController();
  final TextEditingController _searchController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _subjectController = TextEditingController();
  final FocusNode _subjectFocusNode = FocusNode();
  final FocusNode _descriptionFocusNode = FocusNode();
  final FocusNode _searchFocusNode = FocusNode();
  LatLng _currentCenter = const LatLng(-15.7801, -47.9292);
  List<dynamic> _searchResults = [];

  bool get showAttachmentOptions => _showAttachmentOptions;
  List<FileModel> get attachedFiles => _attachedFiles;
  MapController get mapController => _mapController;
  TextEditingController get searchController => _searchController;
  LatLng get currentCenter => _currentCenter;
  List<dynamic> get searchResults => _searchResults;
  TextEditingController get descriptionController => _descriptionController;
  TextEditingController get subjectController => _subjectController;
  FocusNode get subjectFocusNode => _subjectFocusNode;
  FocusNode get descriptionFocusNode => _descriptionFocusNode;
  FocusNode get searchFocusNode => _searchFocusNode;

  void toggleAttachmentOptions() {
    _showAttachmentOptions = !_showAttachmentOptions;
    notifyListeners();
  }

  Future<void> pickAudioFile() async {
    final files = await _filePickerService.pickAudioFiles();
    if (files.isNotEmpty) {
      toggleAttachmentOptions();
      _attachedFiles.addAll(files);
    }
  }

  Future<void> pickImageFile() async {
    final files = await _filePickerService.pickImageFiles();
    if (files.isNotEmpty) {
      toggleAttachmentOptions();
      _attachedFiles.addAll(files);
    }
  }

  Future<void> pickVideoFile() async {
    final files = await _filePickerService.pickVideoFiles();
    if (files.isNotEmpty) {
      toggleAttachmentOptions();
      _attachedFiles.addAll(files);
    }
  }

  void removeAttachedFile(FileModel file) {
    _attachedFiles.removeWhere((attachedFile) => attachedFile.id == file.id);
    notifyListeners();
  }

  Future<void> searchPlaces(String query) async {
    if (query.isEmpty) return;

    final url = Uri.parse(
      'https://nominatim.openstreetmap.org/search?q=$query&format=json&limit=5',
    );

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        _searchResults = json.decode(response.body);
        notifyListeners();
      }
    } catch (e) {
      Exception('Error searching places: $e');
    }
  }

  void moveToLocation(double lat, double lon, String place) {
    _currentCenter = LatLng(lat, lon);
    _searchResults = [];
    _searchController.text = place;
    notifyListeners();
    _mapController.move(_currentCenter, 15.0);
  }

  Future<void> createRegister() async {
    var newRegister = RegisterModel(
      id: Uuid().v4(),
      description: descriptionController.text,
      subject: subjectController.text,
      place: searchController.text,
    );
    try {
      await _registerService.create(newRegister);
      clearFields();
    } catch (e) {
      throw Exception('Error creating register: $e');
    }
  }

  void clearFields() {
    _attachedFiles.clear();
    _descriptionController.clear();
    _subjectController.clear();
    _searchController.clear();
    _currentCenter = const LatLng(-15.7801, -47.9292);
    _searchResults = [];
  }
}
