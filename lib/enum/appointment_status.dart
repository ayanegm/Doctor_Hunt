enum AppointmentStatus {
  upcoming,
  completed,
  cancelled;
  bool get iscompleted=>this==AppointmentStatus.completed;
  bool get iscoming=>this==AppointmentStatus.upcoming;
  bool get iscancelled=>this==AppointmentStatus.cancelled;

}