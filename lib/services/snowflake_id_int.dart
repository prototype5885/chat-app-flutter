class SnowflakeId {
  static const int _epoch = 1772841600000;
  static const int _timeshift = 22;

  final int value;
  final int timestamp;

  SnowflakeId(this.value) : timestamp = (value >> _timeshift) + _epoch;

  factory SnowflakeId.fromInt(int value) => SnowflakeId(value);
  factory SnowflakeId.fromString(String value) => SnowflakeId(int.parse(value));

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is SnowflakeId && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value.toString();
}
