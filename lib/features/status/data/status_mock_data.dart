class StatusCardModel {
  const StatusCardModel({
    required this.title,
    required this.isActive,
    required this.loadPercent,
    required this.memoryPercent,
    required this.uploadValue,
    required this.uploadUnit,
    required this.downloadValue,
    required this.downloadUnit,
    required this.readValue,
    required this.readUnit,
    required this.writeValue,
    required this.writeUnit,
  });

  final String title;
  final bool isActive;
  final double loadPercent;
  final int memoryPercent;
  final int uploadValue;
  final String uploadUnit;
  final int downloadValue;
  final String downloadUnit;
  final int readValue;
  final String readUnit;
  final int writeValue;
  final String writeUnit;
}

abstract final class StatusMockData {
  static const cards = [
    StatusCardModel(
      title: 'Personal Website',
      isActive: false,
      loadPercent: 0.0,
      memoryPercent: 0,
      uploadValue: 0,
      uploadUnit: 'M',
      downloadValue: 0,
      downloadUnit: 'M',
      readValue: 0,
      readUnit: 'M',
      writeValue: 0,
      writeUnit: 'M',
    ),
    StatusCardModel(
      title: 'Ubuntu test digital ocean',
      isActive: true,
      loadPercent: 0.82,
      memoryPercent: 9,
      uploadValue: 18,
      uploadUnit: 'K',
      downloadValue: 9,
      downloadUnit: 'K',
      readValue: 0,
      readUnit: 'M',
      writeValue: 0,
      writeUnit: 'M',
    ),
    StatusCardModel(
      title: 'EezyToken',
      isActive: false,
      loadPercent: 0.0,
      memoryPercent: 0,
      uploadValue: 0,
      uploadUnit: 'M',
      downloadValue: 0,
      downloadUnit: 'M',
      readValue: 0,
      readUnit: 'M',
      writeValue: 0,
      writeUnit: 'M',
    ),
    StatusCardModel(
      title: "Leroy's MacBook",
      isActive: false,
      loadPercent: 0.0,
      memoryPercent: 0,
      uploadValue: 0,
      uploadUnit: 'M',
      downloadValue: 0,
      downloadUnit: 'M',
      readValue: 0,
      readUnit: 'M',
      writeValue: 0,
      writeUnit: 'M',
    ),
  ];
}
