import 'package:flutter/material.dart';
import '../models/athlete_model.dart';
import '../services/static_data_service.dart';

class AthleteController extends ChangeNotifier {
  List<AthleteModel> _athletes = [];
  List<AthleteModel> _filteredAthletes = [];
  bool _isLoading = false;
  String _searchQuery = '';
  String? _selectedRiskFilter;

  List<AthleteModel> get athletes => _filteredAthletes;
  bool get isLoading => _isLoading;
  String get searchQuery => _searchQuery;
  String? get selectedRiskFilter => _selectedRiskFilter;

  Future<void> loadAthletes() async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 500));
    _athletes = StaticDataService.getStaticAthletes();
    _filteredAthletes = _athletes;
    
    _isLoading = false;
    notifyListeners();
  }

  void searchAthletes(String query) {
    _searchQuery = query;
    _applyFilters();
  }

  void filterByRisk(String? riskLevel) {
    _selectedRiskFilter = riskLevel;
    _applyFilters();
  }

  void _applyFilters() {
    _filteredAthletes = _athletes.where((athlete) {
      final matchesSearch = _searchQuery.isEmpty ||
          athlete.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          athlete.team.toLowerCase().contains(_searchQuery.toLowerCase());
      
      final matchesRisk = _selectedRiskFilter == null ||
          athlete.riskLevel == _selectedRiskFilter;
      
      return matchesSearch && matchesRisk;
    }).toList();
    
    notifyListeners();
  }

  void clearFilters() {
    _searchQuery = '';
    _selectedRiskFilter = null;
    _filteredAthletes = _athletes;
    notifyListeners();
  }

  AthleteModel? getAthleteById(String id) {
    try {
      return _athletes.firstWhere((a) => a.id == id);
    } catch (e) {
      return null;
    }
  }

  void updateAthlete(AthleteModel updatedAthlete) {
    final index = _athletes.indexWhere((a) => a.id == updatedAthlete.id);
    if (index != -1) {
      _athletes[index] = updatedAthlete;
      _applyFilters();
    }
  }
}