class UsageData {
  final String id;
  final DateTime date;
  final double downloadUsage;
  final double uploadUsage;
  final double totalUsage;
  final double speed;

  const UsageData({
    required this.id,
    required this.date,
    required this.downloadUsage,
    required this.uploadUsage,
    required this.totalUsage,
    required this.speed,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'date': date.toIso8601String(),
    'downloadUsage': downloadUsage,
    'uploadUsage': uploadUsage,
    'totalUsage': totalUsage,
    'speed': speed,
  };

  factory UsageData.fromJson(Map<String, dynamic> json) => UsageData(
    id: json['id'],
    date: DateTime.parse(json['date']),
    downloadUsage: json['downloadUsage'].toDouble(),
    uploadUsage: json['uploadUsage'].toDouble(),
    totalUsage: json['totalUsage'].toDouble(),
    speed: json['speed'].toDouble(),
  );
}

class Bill {
  final String id;
  final DateTime issueDate;
  final DateTime dueDate;
  final double amount;
  final String status;
  final String subscriptionName;

  const Bill({
    required this.id,
    required this.issueDate,
    required this.dueDate,
    required this.amount,
    required this.status,
    required this.subscriptionName,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'issueDate': issueDate.toIso8601String(),
    'dueDate': dueDate.toIso8601String(),
    'amount': amount,
    'status': status,
    'subscriptionName': subscriptionName,
  };

  factory Bill.fromJson(Map<String, dynamic> json) => Bill(
    id: json['id'],
    issueDate: DateTime.parse(json['issueDate']),
    dueDate: DateTime.parse(json['dueDate']),
    amount: json['amount'].toDouble(),
    status: json['status'],
    subscriptionName: json['subscriptionName'],
  );
}