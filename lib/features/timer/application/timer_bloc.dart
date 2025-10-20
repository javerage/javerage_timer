import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:javerage_timer/features/timer/domain/repositories/timer_repository.dart';
import 'package:javerage_timer/generated/assets.gen.dart';

part 'timer_event.dart';
part 'timer_state.dart';

/// The TimerBloc class in Dart is responsible for managing timer events and states, utilizing a
/// TimerRepository for functionality like starting, ticking, pausing, and resetting timers.
class TimerBloc extends Bloc<TimerEvent, TimerState> {
  TimerBloc({required TimerRepository timerRepository})
      : _timerRepository = timerRepository,
        super(const TimerInitial(duration: _duration)) {
    on<TimerStarted>(_onStarted);
    on<TimerTicked>(_onTicked);
    on<TimerPause>(_onPaused);
    on<TimerResumed>(_onResumed);
    on<TimerReset>(_onReset);
    on<TimerLapPressed>(_onLapPressed);
    _player = AudioPlayer();
    _playerSubscription = _player.onPlayerComplete.listen((event) {
      if (_loopCount < 2) {
        _loopCount++;
        _playSound();
      }
    });
  }

  final TimerRepository _timerRepository;
  static const int _duration = 0;
  late final AudioPlayer _player;
  int _loopCount = 0;

  StreamSubscription<int>? _tickerSubscription;
  StreamSubscription? _playerSubscription;

  @override
  Future<void> close() {
    _tickerSubscription?.cancel();
    _playerSubscription?.cancel();
    _player.dispose();
    return super.close();
  }

  void _onStarted(TimerStarted event, Emitter<TimerState> emit) {
    emit(
      TimerTicking(
        duration: event.duration,
        initialDuration: event.duration,
      ),
    );
    _tickerSubscription?.cancel();
    _tickerSubscription = _timerRepository
        .ticker()
        .listen((ticks) => add(TimerTicked(duration: event.duration - ticks)));
  }

  void _onTicked(TimerTicked event, Emitter<TimerState> emit) {
    if (event.duration > 0) {
      emit(
        TimerTicking(
          duration: event.duration,
          initialDuration: (state as TimerTicking).initialDuration,
          laps: (state as TimerTicking).laps,
        ),
      );
    } else {
      _loopCount = 0;
      _playSound();
      emit(const TimerFinished());
    }
  }

  void _onPaused(TimerPause event, Emitter<TimerState> emit) {
    if (state is TimerTicking) {
      final tickingState = state as TimerTicking;
      _tickerSubscription?.pause();
      emit(
        TimerPaused(
          duration: tickingState.duration,
          initialDuration: tickingState.initialDuration,
          laps: tickingState.laps,
        ),
      );
    }
  }

  void _onResumed(TimerResumed event, Emitter<TimerState> emit) {
    if (state is TimerPaused) {
      final pausedState = state as TimerPaused;
      _tickerSubscription?.resume();
      emit(
        TimerTicking(
          duration: pausedState.duration,
          initialDuration: pausedState.initialDuration,
          laps: pausedState.laps,
        ),
      );
    }
  }

  void _onReset(TimerReset event, Emitter<TimerState> emit) {
    _tickerSubscription?.cancel();
    _player.stop();
    _loopCount = 0;
    emit(const TimerInitial(duration: _duration));
  }

  void _onLapPressed(TimerLapPressed event, Emitter<TimerState> emit) {
    if (state is TimerTicking) {
      final currentState = state as TimerTicking;
      final newLaps = List<int>.from(currentState.laps)
        ..add(currentState.duration);
      emit(
        TimerTicking(
          duration: currentState.duration,
          initialDuration: currentState.initialDuration,
          laps: newLaps,
        ),
      );
    }
  }

  void _playSound() {
    final path = Assets.sounds.completionSound.replaceFirst('assets/', '');
    _player.play(AssetSource(path));
  }
}