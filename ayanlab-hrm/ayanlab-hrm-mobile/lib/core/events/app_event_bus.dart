import 'dart:async';

/// Local stand-in for platform Kafka until P0 event bus lands.
sealed class AppEvent {
  const AppEvent({required this.at});
  final DateTime at;
}

class HireEvent extends AppEvent {
  const HireEvent({
    required this.jobId,
    required this.applicantName,
    required super.at,
  });
  final String jobId;
  final String applicantName;
}

class StopHiringEvent extends AppEvent {
  const StopHiringEvent({
    required this.jobId,
    required this.jobName,
    required this.reason,
    required super.at,
  });
  final String jobId;
  final String jobName;
  final String reason;
}

class PhotoApprovalEvent extends AppEvent {
  const PhotoApprovalEvent({
    required this.photoId,
    required this.status,
    required super.at,
  });
  final String photoId;
  final String status;
}

class AppEventBus {
  AppEventBus._();
  static final instance = AppEventBus._();

  final _controller = StreamController<AppEvent>.broadcast();

  Stream<AppEvent> get stream => _controller.stream;

  void publish(AppEvent event) {
    if (!_controller.isClosed) _controller.add(event);
  }

  void dispose() => _controller.close();
}
