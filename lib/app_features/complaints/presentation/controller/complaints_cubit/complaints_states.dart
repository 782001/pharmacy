abstract class ComplaintsState {}

class ComplaintsInitialState extends ComplaintsState {}

class GetComplaintsLoadingState extends ComplaintsState {}

class GetComplaintsErrorState extends ComplaintsState {


  GetComplaintsErrorState();
}

class GetComplaintsSucssesState extends ComplaintsState {
  final String message;

  GetComplaintsSucssesState({
    required this.message,
  });
}

class GetSingleComplaintLoadingState extends ComplaintsState {}

class GetSingleComplaintErrorState extends ComplaintsState {


  GetSingleComplaintErrorState();
}

class GetSingleComplaintSucssesState extends ComplaintsState {
  final String message;

  GetSingleComplaintSucssesState({
    required this.message,
  });
}
class SubmitComplaintsLoadingState extends ComplaintsState {}

class SubmitComplaintsErrorState extends ComplaintsState {


  SubmitComplaintsErrorState();
}

class SubmitComplaintsSucssesState extends ComplaintsState {
  final String message;

  SubmitComplaintsSucssesState({
    required this.message,
  });
}
