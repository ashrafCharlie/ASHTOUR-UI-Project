import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:travel_and_hotel_booking_ui/core/localization/app_localizations.dart';
import 'package:travel_and_hotel_booking_ui/core/localization/cubit/locale_cubit.dart';

import 'package:travel_and_hotel_booking_ui/core/theme/app_colors.dart';
import 'package:travel_and_hotel_booking_ui/core/theme/app_radius.dart';
import 'package:travel_and_hotel_booking_ui/core/theme/app_spacing.dart';
import 'package:travel_and_hotel_booking_ui/core/theme/app_typography.dart';
import 'package:travel_and_hotel_booking_ui/core/theme/cubit/theme_cubit.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final langCode = Localizations.localeOf(context).languageCode;
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: 1000),
              child: Padding(
                  padding: EdgeInsets.all(AppSpacing.lg),
              
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                          Text(l10n.welcome,style:textTheme.bodyMedium,),
                          SizedBox(height: AppSpacing.xs,),
                          Text("Ashraf", style:textTheme.headlineLarge,),
                        ],),
                  
                       Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                           IconButton(onPressed: (){
                          context.read<ThemeCubit>().toggleTheme();
                        }, icon: Icon(
                          Theme.of(context).brightness == Brightness.dark? Icons.light_mode: Icons.dark_mode,
                        )),
                        TextButton(onPressed: (){
                          context.read<LocaleCubit>().changeLocale(langCode == "en" ? "bn":"en");
                        }, child: Card(
                          
                          color: langCode == 'en'? Colors.green:Colors.pinkAccent,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Text(langCode == "en" ? "BN":"EN"),
                          ),
                        )),
                        ],
                       ),
                  
                  
                        CircleAvatar(
                          radius: AppRadius.xl,
                          backgroundColor: AppColors.surface,
                          backgroundImage: NetworkImage('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQN6fgg9S3cFFXRJ6NoYqT_dNmuIgiGFVsN7E60cskLiqkzsP2YRMGifCUb&s=10',
                          
                          )
                           ),
                      ],),
                      SizedBox(height: AppSpacing.xl,),
                      TextField(
                        decoration: InputDecoration(
                          hintText:l10n.searchHint,
                          prefixIcon: Icon(Icons.search),
                          suffixIcon: IconButton(onPressed: (){}, icon: Icon(Icons.filter_list))
                        ),
                      ),
                      SizedBox(height: AppSpacing.xl,),
                      Text(l10n.category,style: textTheme.titleLarge,),
                      SizedBox(height:AppSpacing.xs,),
                      SizedBox(
                        height: 50,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: 15,
                          itemBuilder: (context, index) {
                            return   Container(
                              padding: EdgeInsets.symmetric(horizontal: 15,vertical: 8),
                              margin: EdgeInsets.only(right: 8),
                              decoration: BoxDecoration(
                                color: Theme.of(context).colorScheme.surface,
                                borderRadius: BorderRadius.circular(50),
                                border: Border.all(color: Theme.of(context).dividerColor),
                              ),
                              child: Center(child: Text("Beach",style: textTheme.labelLarge,),),
                            );
                          },),
                      ),
                  
                      SizedBox(height: AppSpacing.xl,),
                  
                      Text("Featured Hotels",style: textTheme.titleLarge,),
                  
                      SizedBox(height:AppSpacing.md),
                  
                      Container(
                        height: 200,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(AppRadius.lg),
                          ),
                        clipBehavior: Clip.antiAlias,
                        child: Stack(
                          children: [
                            Image.network('https://images.unsplash.com/photo-1566073771259-6a8506099945?q=80&w=1000&auto=format&fit=crop',
                            fit: BoxFit.cover,
                            width: double.infinity,
                            ),
                            Positioned(
                              bottom: 0,
                              left: 0,
                              right: 0,
                              child:Container(
                                padding: EdgeInsets.all(AppSpacing.lg),
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                    Colors.transparent,Colors.black87,
                                  ],
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter
                                    
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text("The Ritz Palace",style: textTheme.titleLarge!.copyWith(color: Colors.white),),
                  
                                    SizedBox(height: AppSpacing.xs,),
                  
                                    Text("\$240 / night", style: AppTypography.bodyLarge.copyWith(
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.bold
                                    ),)
                                  ],
                                ),
                              ) ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          )
      )
    );
  }
}