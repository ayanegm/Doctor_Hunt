import 'package:doctor_hunt/features/admin/data/repo/admin_repository.dart';
import 'package:doctor_hunt/features/admin/data/service/admin_service.dart';
import 'package:doctor_hunt/features/admin/presentation/controllers/cubit/admin_cubit.dart';
import 'package:doctor_hunt/features/admin/presentation/widgets/custom_appbar.dart';
import 'package:doctor_hunt/features/admin/presentation/widgets/doctor_container.dart';
import 'package:doctor_hunt/features/admin/presentation/widgets/floating_action_button.dart';
import 'package:doctor_hunt/features/admin/presentation/widgets/horizotanl_filter_row.dart';
import 'package:doctor_hunt/features/admin/presentation/widgets/statistics_container.dart';
import 'package:doctor_hunt/features/patient/doctors/presentation/cubit/doctors_cubit.dart';
import 'package:doctor_hunt/features/patient/doctors/presentation/cubit/doctors_state.dart';
import 'package:doctor_hunt/features/admin/presentation/widgets/admin_custom_scaffold.dart';
import 'package:doctor_hunt/core/widgets/search_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class DoctorListScreen extends StatelessWidget {
  DoctorListScreen({super.key});
  final TextEditingController searchText = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final TextEditingController searchText = TextEditingController();
    final screenHeight = MediaQuery.sizeOf(context).height;
    final screenWidth = MediaQuery.sizeOf(context).width;

    return BlocProvider(
        create: (context) =>
            AdminCubit(AdminRepository(adminService: AdminService()))
              ..getAllDoctors(),
        child: Builder(builder: (innerContext) {
          return AdminCustomScaffold(
            appBar: CustomAppbar(title: 'Doctors'),
            body: Stack(
              children: [
                BlocBuilder<AdminCubit, AdminState>(
                  builder: (context, state) {
                    int totalDoctorsCount = 0;
                    if (state is DoctorsSuccessState) {
                      totalDoctorsCount = state.doctorsList.length;
                    }
                    return Column(
                      children: [
                        Row(
                          children: [
                            StatisticsContainer(
                              title: 'Active Doctors',
                              value: totalDoctorsCount,
                            ),
                            SizedBox(width: 12.w),
                            StatisticsContainer(
                              title: 'Total Doctors',
                              value: totalDoctorsCount,
                            ),
                          ],
                        ),
                        SizedBox(height: 8.h),
                        SearchTextField(
                          controller: searchText,
                          hintText: 'Search doctors...',
                        ),
                        SizedBox(height: 14.h),
                        HorizontalFilterChips(),
                        SizedBox(height: 14.h),
                        SizedBox(
                            height: 0.50 * screenHeight,
                            child: BlocBuilder<AdminCubit, AdminState>(
                              builder: (context, state) {
                                if (state is AdminLoadingState) {
                                  return const Center(
                                      child: CircularProgressIndicator());
                                } else if (state is DoctorsSuccessState) {
                                  final doctors = state.doctorsList;
                                  if (doctors.isEmpty) {
                                    return const Center(
                                        child: Text('No doctors found'));
                                  }

                                  return ListView.builder(
                                    itemCount: doctors.length,
                                    itemBuilder: (context, index) {
                                      return Padding(
                                        padding: EdgeInsets.only(bottom: 12.h),
                                        child: GestureDetector(
                                          onTap: () async {
                                            await context.push(
                                              '/EditDoctorScreen',
                                              extra: doctors[index],
                                            );
                                            if (innerContext.mounted) {
                                              innerContext
                                                  .read<AdminCubit>()
                                                  .getAllDoctors();
                                            }
                                          },
                                          child: DoctorContainer(
                                              doctorModel: doctors[index]),
                                        ),
                                      );
                                    },
                                  );
                                } else if (state is AdminFailureState) {
                                  return Center(
                                      child: Text(state.errorMessage));
                                }
                                return const SizedBox();
                              },
                            )),
                      ],
                    );
                  },
                ),
                Positioned(
                  bottom: 12,
                  right: 0,
                  child: FloatingButton(
                    onTap: () async {
                      final result =
                          await innerContext.push<bool>('/CreateDoctorScreen');
                      if (result == true && innerContext.mounted) {
                        innerContext.read<AdminCubit>().getAllDoctors();
                      }
                    },
                  ),
                ),
              ],
            ),
          );
        }));
  }
}
