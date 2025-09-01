import 'package:event/providers/event_list_provider.dart';
import 'package:event/utils/app_assets.dart';
import 'package:event/utils/app_colors.dart';
import 'package:event/utils/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../providers/user_provider.dart';
import '../home_tab/widget/event_items.dart';
import '../widgets/custom_txt_form.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
class FavTab extends StatefulWidget {
  FavTab({super.key});

  @override
  State<FavTab> createState() => _FavTabState();
}

class _FavTabState extends State<FavTab> {
TextEditingController searchController=TextEditingController();
late EventListProvider eventListProvider;
late UserProvider userProvider;
@override
  void initState() {
    // TODO: implement initState
    super.initState();
   WidgetsBinding.instance.addPostFrameCallback( (_) {
     eventListProvider.getAllFavEvent(userProvider.currentUser!.id);
   },);

  }
  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
  eventListProvider=Provider.of<EventListProvider>(context);
  userProvider=Provider.of<UserProvider>(context);
    return SafeArea(child:
    Column(
        children: [
          SizedBox(height: height*0.04,),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width*0.04),
            child: CustomTxtForm(
              colorBorderSide: AppColors.primaryLight,
              hintText: AppLocalizations.of(context)!.search_for_event,
              hintStyle: AppStyles.bold14Primary,
              prefixIcon: Image.asset(AppAssets.iconSearch),
              controller:searchController,
            ),
          ),
          Expanded(
              child:eventListProvider.favEventList.isEmpty?
                  Center(
                    child: Text(AppLocalizations.of(context)!.no_favourite_event_found,style: AppStyles.bold20Black,),
                  )
                  :
              ListView.separated(
                  padding: EdgeInsets.symmetric(
                      vertical: height*0.01
                  ),
                  itemBuilder: (context, index) {
                    return EventItems(event: eventListProvider.favEventList[index]);
                  },
                  separatorBuilder: (context, index) {
                    return SizedBox(height: height*0.001,);
                  },
                  itemCount:eventListProvider.favEventList.length)
          )
        ],
    ));
  }
}