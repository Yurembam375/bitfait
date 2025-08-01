
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TransactionProvider extends ChangeNotifier {
  
  double _depositAmount = 0.0;
  double _withdrawalAmount = 0.0;
  double _sellAmount = 0.0;
  double _totalDepositAmount = 0.0; // Tracks total deposited amount
  double _totalWithdrawalAmount = 0.0; // Tracks total withdrawn amount
  double _availableAmount = 0.0; // Available balance
  final double _commissionRate = 2.0; // 2% commission
  String _network = "USDT";
  // Getters
  double get depositAmount => _depositAmount;
  double get withdrawalAmount => _withdrawalAmount;
  double get sellAmount => _sellAmount;
  double get totalDepositAmount => _totalDepositAmount;
  double get totalWithdrawalAmount => _totalWithdrawalAmount;
  double get availableAmount => _availableAmount;
  double get commissionRate => _commissionRate;
  String get network => _network;

  // Load stored data from SharedPreferences
  Future<void> loadTransactionData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    _depositAmount = prefs.getDouble('deposit_amount') ?? 0.0;
    _withdrawalAmount = prefs.getDouble('withdrawal_amount') ?? 0.0;
    _sellAmount = prefs.getDouble('sell_amount') ?? 0.0;
    _totalDepositAmount = prefs.getDouble('total_deposit_amount') ?? 0.0;
    _totalWithdrawalAmount = prefs.getDouble('total_withdrawal_amount') ?? 0.0;
    _availableAmount = prefs.getDouble('available_amount') ?? _depositAmount; // Load or set default
    _network = prefs.getString('deposit_network') ?? "USDT";
    notifyListeners();
  }

  // Save deposit and update available balance
  Future<void> saveDeposit(double amount, String network) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    _depositAmount += amount;
    _totalDepositAmount += amount;
    _availableAmount += amount; // Update available balance
    _network = network;
    await prefs.setDouble('deposit_amount', _depositAmount);
    await prefs.setDouble('total_deposit_amount', _totalDepositAmount);
    await prefs.setDouble('available_amount', _availableAmount);
    await prefs.setString('deposit_network', network);
    notifyListeners();
  }
  // Save withdrawal and update available balance
  Future<void> saveWithdrawal(double amount) async {
    if (amount > _availableAmount) return; // Prevent overdraft
    SharedPreferences prefs = await SharedPreferences.getInstance();
    
    _withdrawalAmount += amount;
    _totalWithdrawalAmount += amount;
    _availableAmount -= amount; // Deduct from available balance
    _depositAmount -= amount;

    await prefs.setDouble('withdrawal_amount', _withdrawalAmount);
    await prefs.setDouble('total_withdrawal_amount', _totalWithdrawalAmount);
    await prefs.setDouble('deposit_amount', _depositAmount);
    await prefs.setDouble('available_amount', _availableAmount);
    
    notifyListeners();
  }

  // Sell transaction with commission deduction
  Future<void> sellAsset(double amount) async {
    if (amount > _availableAmount) return;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    
    double commission = (amount * _commissionRate) / 100;
    double finalAmount = amount - commission;
    
    _sellAmount += finalAmount;
    _depositAmount -= amount;
    _availableAmount -= amount; // Deduct full amount before commission

    await prefs.setDouble('sell_amount', _sellAmount);
    await prefs.setDouble('deposit_amount', _depositAmount);
    await prefs.setDouble('available_amount', _availableAmount);
    notifyListeners();
  }
}
