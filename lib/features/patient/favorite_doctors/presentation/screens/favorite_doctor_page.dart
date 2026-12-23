import 'package:doctor_hunt/core/widgets/custom_doctor_details_appbar.dart';
import 'package:doctor_hunt/core/widgets/custom_scaffold.dart';
import 'package:doctor_hunt/features/patient/favorite_doctors/presentation/widgets/favorite_doctor_card.dart';
import 'package:doctor_hunt/core/widgets/search_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FavoriteDoctorPage extends StatefulWidget {
  const FavoriteDoctorPage({super.key});

  @override
  State<FavoriteDoctorPage> createState() => _FavoriteDoctorPageState();
}

class _FavoriteDoctorPageState extends State<FavoriteDoctorPage> {
  final TextEditingController searchText = TextEditingController();

  @override
  void dispose() {
    searchText.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomScaffold(
        appBar: const CustomDoctorDetailsAppbar(title: 'Favourite Doctors'),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              SizedBox(height: 68.h),
              SearchTextField(
                controller: searchText,
                hintText: 'Search doctors...',
              ),
              Expanded(
                child: GridView.builder(
                  physics: const BouncingScrollPhysics(),
                  shrinkWrap: true,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,

                    crossAxisSpacing: 16.w,
                    mainAxisSpacing: 16.h,
                    childAspectRatio: 160 / 195,
                  ),
                  itemBuilder: (context, index) {
                    return FavoriteDoctorCard();
                  },
                  itemCount: 10,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
