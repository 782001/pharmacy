import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pharmacy/app_features/categories/domain/entities/search_for_product_by_category_id_entity.dart';
import 'package:pharmacy/app_features/complaints/domain/entities/get_complaints_entity.dart';
import 'package:pharmacy/app_features/complaints/domain/entities/get_single_complaint_entity.dart';
import 'package:pharmacy/app_features/complaints/domain/entities/submit_complaints_entity.dart';
import 'package:pharmacy/app_features/complaints/domain/usecases/get_complaints_usecase.dart';
import 'package:pharmacy/app_features/complaints/domain/usecases/get_single_complaint_usecase.dart';
import 'package:pharmacy/app_features/complaints/domain/usecases/submit_complaints_usecase.dart';
import 'package:pharmacy/app_features/complaints/presentation/controller/complaints_cubit/complaints_states.dart';

class ComplaintsCubit extends Cubit<ComplaintsState> {
  final GetComplaintsUseCase kGetComplaintsUseCase;
  final GetSingleComplaintUseCase kGetSingleComplaintUseCase;
  final SubmitComplaintsUseCase kSubmitComplaintsUseCase;

  ComplaintsCubit({
    required this.kGetComplaintsUseCase,
    required this.kGetSingleComplaintUseCase,
    required this.kSubmitComplaintsUseCase,
  }) : super(ComplaintsInitialState());

  static ComplaintsCubit get(context) =>
      BlocProvider.of<ComplaintsCubit>(context);
  GetComplaintsResponseEntity? getComplaintResponseEntity;
  void getComplaintsMithode() async {
    emit(GetComplaintsLoadingState());

    final response = await kGetComplaintsUseCase(GetComplaintsParameters());

    response.fold(
      (failure) {
        debugPrint('Failure: GetComplaintsErrorState');
        emit(GetComplaintsErrorState());
      },
      (r) {
        getComplaintResponseEntity = r;
        debugPrint('Success: ${r.message}');
        emit(GetComplaintsSucssesState(message: r.message!));
      },
    );
  }

  GetSingleComplaintResponseEntity? getSingleComplaintResponseEntity;
  void getSingleComplaintMithode({required String complaintId}) async {
    emit(GetSingleComplaintLoadingState());

    final response = await kGetSingleComplaintUseCase(
      GetSingleComplaintParameters(complaintId: complaintId),
    );

    response.fold(
      (failure) {
        debugPrint('Failure: GetSingleComplaintErrorState');
        emit(GetSingleComplaintErrorState());
      },
      (r) {
        getSingleComplaintResponseEntity = r;
        debugPrint('Success: ${r.message}');
        emit(GetSingleComplaintSucssesState(message: r.message!));
      },
    );
  }

  SubmitComplaintResponseEntity? submitComplaintResponseEntity;
  void submitComplaintsMithode({
    required String orderId,
    required String subject,
    required String message,
    required File? attachment,
  }) async {
    emit(SubmitComplaintsLoadingState());

    final response = await kSubmitComplaintsUseCase(
      SubmitComplaintsParameters(
        orderId: orderId,
        subject: subject,
        message: message,
        attachment: attachment,
      ),
    );

    response.fold(
      (failure) {
        debugPrint('Failure: SubmitComplaintsErrorState');
        emit(SubmitComplaintsErrorState());
      },
      (r) {
        submitComplaintResponseEntity = r;
        debugPrint('Success: ${r.message}');
        emit(SubmitComplaintsSucssesState(message: r.message!));
      },
    );
  }
}
