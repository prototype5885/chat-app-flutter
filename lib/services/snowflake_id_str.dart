class SnowflakeId {
  static final BigInt _epoch = BigInt.from(1772841600000);
  static const int _timeshift = 22;

  final String value;
  final int timestamp;

  SnowflakeId(this.value)
    : timestamp = ((BigInt.parse(value) >> _timeshift) + _epoch).toInt();

  factory SnowflakeId.fromInt(int value) => SnowflakeId('$value');
  factory SnowflakeId.fromString(String value) => SnowflakeId(value);

  @override
  bool operator ==(Object other) =>
      identical(this, other) || other is SnowflakeId && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value.toString();
}
