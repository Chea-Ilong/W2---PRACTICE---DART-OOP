class MyDuration {
  final int _milliseconds;

  MyDuration(this._milliseconds)
      : assert(_milliseconds >= 0,
            "Duration shall always be greater or equal to 0");

  MyDuration.milliseconds(int millisecond) : this._milliseconds = millisecond;
  int get milliseconds => _milliseconds;

  MyDuration.fromHours(int hour) : this(hour * (1000 * 60 * 60));

  MyDuration.fromMinutes(int minutes) : this(minutes * (1000 * 60));

  MyDuration.fromSeconds(int seconds) : this(seconds * 1000);

  MyDuration operator +(MyDuration other) {
    return MyDuration(_milliseconds + other._milliseconds);
  }

  MyDuration operator -(MyDuration other) {
    if ((_milliseconds - other._milliseconds) < 0) {
      throw Exception("cannot be negative");
    }

    return MyDuration(_milliseconds - other._milliseconds);
  }

  bool operator >(MyDuration other) {
    return milliseconds > other._milliseconds;
  }

  // Display the duration in a readable format
  @override
  String toString() {
    int seconds = (_milliseconds / 1000).round();
    int minutes = (seconds / 60).floor();
    seconds = seconds % 60;
    int hours = (minutes / 60).floor();
    minutes = minutes % 60;
    return '$hours hours, $minutes minutes, $seconds seconds';
  }
}

void main() {
 
  MyDuration duration1 = MyDuration.fromHours(3); // 3 hours
  MyDuration duration2 = MyDuration.fromMinutes(45); // 45 minutes

  print((duration1 + duration2).toString()); // 3 hours, 45 minutes, 0 seconds
  print(duration1 > duration2); //true
  print((duration1 - duration2).toString()); // 2 hours, 15 minutes, 0 seconds

  try {
    print(duration2 - duration1); // This will throw an exception
  } catch (e) {
    print(e);
  }
}
