import 'package:flutter/material.dart';
import 'package:travel_and_hotel_booking_ui/core/theme/app_colors.dart';
import 'package:travel_and_hotel_booking_ui/core/theme/app_radius.dart';
import 'package:travel_and_hotel_booking_ui/core/theme/app_spacing.dart';
import 'package:travel_and_hotel_booking_ui/core/theme/app_typography.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
          child: Padding(
              padding: EdgeInsets.all(AppSpacing.lg),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                    Text("Welcome back!",style:AppTypography.bodySmall,),
                    SizedBox(height: AppSpacing.xs,),
                    Text("Ashraf", style: AppTypography.h2,),
                  ],),
                  CircleAvatar(
                    radius: AppRadius.xl,
                    backgroundColor: AppColors.surface,
                  ),
                ],),
                SizedBox(height: AppSpacing.xl,),
                TextField(
                  decoration: InputDecoration(
                    hintText: "Where do you want to go?",
                    prefixIcon: Icon(Icons.search),
                    suffixIcon: IconButton(onPressed: (){}, icon: Icon(Icons.filter_list))
                  ),
                ),
                SizedBox(height: AppSpacing.xl,),
                Text("Categories",style: AppTypography.h3,),
                SizedBox(height:AppSpacing.xs,),
                SizedBox(
                  height: 50,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                        margin: EdgeInsets.only(right: 8),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(50),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Center(child: Text("Beach",style: AppTypography.label,),),
                      ),

                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                        margin: EdgeInsets.only(right: 8),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(50),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Center(child: Text("Beach",style: AppTypography.label,),),
                      ),

                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                        margin: EdgeInsets.only(right: 8),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(50),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Center(child: Text("Beach",style: AppTypography.label,),),
                      ),

                    ],
                  ),
                )
              ],
            ),
          )
      )
    );
  }
}