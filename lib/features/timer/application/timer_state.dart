part of 'timer_bloc.dart';

/// The `sealed class TimerState extends Equatable` in Dart is defining a base class `TimerState` that
/// is marked as `sealed`. In Dart, a sealed class restricts its subclasses to be defined in the same
/// file. This helps in ensuring that all possible subclasses of `TimerState` are known and handled
/// within the same file.
sealed class TimerState extends Equatable {
  const TimerState({required this.duration});
  final int duration;

  @override
  List<Object> get props => [duration];
}

/// The `TimerInitial` class represents the initial state of a timer with a specified duration in Dart.
class TimerInitial extends TimerState {
  const TimerInitial({required super.duration});

  @override
  String toString() => 'TimerInitial { duration: $duration }';
}

/// The `TimerTicking` class represents the state of a timer that is currently ticking with a specific
/// duration.
class TimerTicking extends TimerState {
  const TimerTicking({
    required super.duration,
    required this.initialDuration,
    this.laps = const [],
  });
  final int initialDuration;
  final List<int> laps;

  @override
  List<Object> get props => [duration, initialDuration, laps];

  @override
  String toString() =>
      'TimerTicking { duration: $duration, initialDuration: $initialDuration, laps: ${laps.length} }';
}

/// The `TimerPaused` class represents the state of a timer that is currently paused with a specific
/// duration.
class TimerPaused extends TimerState {
  const TimerPaused({
    required super.duration,
    required this.initialDuration,
    this.laps = const [],
  });
  final int initialDuration;
  final List<int> laps;

  @override
  List<Object> get props => [duration, initialDuration, laps];

  @override
  String toString() =>
      'TimerPaused { duration: $duration, initialDuration: $initialDuration, laps: ${laps.length} }';
}

/// The `TimerFinished` class represents a state where the timer has finished.
class TimerFinished extends TimerState {
  const TimerFinished() : super(duration: 0);
}
