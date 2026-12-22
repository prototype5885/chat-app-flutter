class SnowflakeId {
  static const int _epoch = 1772841600;
  static const int _timeshift = 22;

  final int value;

  const SnowflakeId(this.value);

  factory SnowflakeId.fromInt(int value) => SnowflakeId(value);
  factory SnowflakeId.fromString(String value) => SnowflakeId(int.parse(value));

  int get timestamp => (value >> _timeshift) + _epoch;

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is SnowflakeId && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value.toString();
}
