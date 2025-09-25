import 'package:ecd/common/abstact_base/base_model.dart';

class SHGMonthlyFinancialModel extends BaseModel {
  final String name;
  final String shg;
  final String location;
  final String month;
  final int year;
  final int date;
  final DateTime recordedOn;
  final String recordedBy;

  // Income
  final double saving;
  final double interest;
  final double penality;
  final double profitFromIga;
  final double gift;
  final double incomeOther;
  final double totalIncome;

  // Expense
  final double loanGivenOut;
  final double groupIgaExpense;
  final double stationary;
  final double expenseOthers;
  final String remark;
  final double totalExpense;

  // Balance
  final double cashAtHand;
  final double cashAtLoan;
  final double cashAtBank;
  final double totalAsset;

  // Loan & Capital
  final double amountOfLoanGivenOut;
  final int numberOfMembersTakenLoans;
  final double externalLoans;
  final double capitalOfTheGroup;

  SHGMonthlyFinancialModel({
    required this.name,
    required this.shg,
    required this.location,
    required this.month,
    required this.year,
    required this.date,
    required this.recordedOn,
    required this.recordedBy,
    required this.saving,
    required this.interest,
    required this.penality,
    required this.profitFromIga,
    required this.gift,
    required this.incomeOther,
    required this.totalIncome,
    required this.loanGivenOut,
    required this.groupIgaExpense,
    required this.stationary,
    required this.expenseOthers,
    required this.remark,
    required this.totalExpense,
    required this.cashAtHand,
    required this.cashAtLoan,
    required this.cashAtBank,
    required this.totalAsset,
    required this.amountOfLoanGivenOut,
    required this.numberOfMembersTakenLoans,
    required this.externalLoans,
    required this.capitalOfTheGroup,
  });

  factory SHGMonthlyFinancialModel.fromJson(Map<String, dynamic> json) {
    return SHGMonthlyFinancialModel(
      name: json['name'] ?? '',
      shg: json['shg'] ?? '',
      location: json['location'] ?? '',
      month: json['month'] ?? '',
      year: (json['year'] is int)
          ? json['year']
          : int.tryParse(json['year']?.toString() ?? '0') ?? 0,
      date: (json['date'] is int)
          ? json['date']
          : int.tryParse(json['date']?.toString() ?? '0') ?? 0,
      recordedOn:
          DateTime.tryParse(json['recorded_on'] ?? '') ?? DateTime.now(),
      recordedBy: json['recorded_by'] ?? '',
      saving: _toDouble(json['saving']),
      interest: _toDouble(json['interest']),
      penality: _toDouble(json['penality']),
      profitFromIga: _toDouble(json['profit_from_iga']),
      gift: _toDouble(json['gift']),
      incomeOther: _toDouble(json['income_other']),
      totalIncome: _toDouble(json['total_income']),
      loanGivenOut: _toDouble(json['loan_given_out']),
      groupIgaExpense: _toDouble(json['group_iga_expense']),
      stationary: _toDouble(json['stationary']),
      expenseOthers: _toDouble(json['expense_others']),
      remark: json['remark'] ?? '',
      totalExpense: _toDouble(json['total_expense']),
      cashAtHand: _toDouble(json['cash_at_hand']),
      cashAtLoan: _toDouble(json['cash_at_loan']),
      cashAtBank: _toDouble(json['cash_at_bank']),
      totalAsset: _toDouble(json['total_asset']),
      amountOfLoanGivenOut: _toDouble(json['amount_of_loan_given_out']),
      numberOfMembersTakenLoans: (json['number_of_members_taken_loans'] is int)
          ? json['number_of_members_taken_loans']
          : int.tryParse(
                  json['number_of_members_taken_loans']?.toString() ?? '0') ??
              0,
      externalLoans: _toDouble(json['external_loans']),
      capitalOfTheGroup: _toDouble(json['capital_of_the_group']),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'shg': shg,
      'location': location,
      'month': month,
      'year': year,
      'date': date,
      'recorded_on': recordedOn.toIso8601String(),
      'recorded_by': recordedBy,
      'saving': saving,
      'interest': interest,
      'penality': penality,
      'profit_from_iga': profitFromIga,
      'gift': gift,
      'income_other': incomeOther,
      'total_income': totalIncome,
      'loan_given_out': loanGivenOut,
      'group_iga_expense': groupIgaExpense,
      'stationary': stationary,
      'expense_others': expenseOthers,
      'remark': remark,
      'total_expense': totalExpense,
      'cash_at_hand': cashAtHand,
      'cash_at_loan': cashAtLoan,
      'cash_at_bank': cashAtBank,
      'total_asset': totalAsset,
      'amount_of_loan_given_out': amountOfLoanGivenOut,
      'number_of_members_taken_loans': numberOfMembersTakenLoans,
      'external_loans': externalLoans,
      'capital_of_the_group': capitalOfTheGroup,
    };
  }

  @override
  String get docName => name;

  // helper to safely parse doubles
  static double _toDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    return double.tryParse(value.toString()) ?? 0.0;
  }
}
