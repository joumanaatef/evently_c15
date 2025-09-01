import 'package:event/firebase_utils.dart';
import 'package:event/providers/event_list_provider.dart';
import 'package:event/providers/user_provider.dart';
import 'package:event/utils/app_assets.dart';
import 'package:event/utils/app_colors.dart';
import 'package:event/utils/app_routes.dart';
import 'package:event/utils/app_styles.dart';
import 'package:event/utils/dialog_utils.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import '../home/tabs/widgets/custom_buttom.dart';
import '../home/tabs/widgets/custom_txt_form.dart';

class LoginScreen extends StatefulWidget {
   LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
TextEditingController emailController=TextEditingController();

   TextEditingController passwordController=TextEditingController();

   var formKey=GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return Scaffold(
     body:SafeArea(
       child:SingleChildScrollView(
         child: Padding(
           padding: EdgeInsets.symmetric(horizontal: width*0.04),
           child: Column(
             crossAxisAlignment: CrossAxisAlignment.stretch,
             children: [
               SizedBox(height: height*0.02,),
           Image.asset(AppAssets.logoEve,height: height*0.21,),
               SizedBox(height: height*0.02,),
               Form(
                 key: formKey,
                   child: Column(
                     crossAxisAlignment: CrossAxisAlignment.stretch,
                     children: [
                       CustomTxtForm(
                         prefixIcon:Image.asset(AppAssets.iconEmail),
                         hintText:AppLocalizations.of(context)!.email,
                         controller:emailController,
                         keyboardType: TextInputType.emailAddress,
                         validator: (text){
                           if(text==null || text.trim().isEmpty){
                             return AppLocalizations.of(context)!.please_enter_email;
                           }
                           final bool emailValid =
                           RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                               .hasMatch(text.trim());
                           if(!emailValid){
                             return AppLocalizations.of(context)!.please_enter_valid_email;
                           }
                           return null;
                         },
                       ),
                       SizedBox(height: height*0.02,),
                       CustomTxtForm(
                         prefixIcon:Image.asset(AppAssets.iconPassword),
                         hintText:AppLocalizations.of(context)!.password,
                         suffixIcon: Image.asset(AppAssets.iconSuffix),
                         controller:passwordController ,
                         obscureText: true,
                         validator: (text){
                           if(text==null || text.trim().isEmpty){
                             return AppLocalizations.of(context)!.please_enter_password;
                           }
                           if(text.length<6){
                             return AppLocalizations.of(context)!.please_must_be_at_least_character ;
                           }
                           return null;
                         },
                       ),
                       SizedBox(height: height*0.02,),
                       TextButton(
                           onPressed: (){},
                           child:Row(
                             mainAxisAlignment: MainAxisAlignment.end,
                             children: [
                               Text(AppLocalizations.of(context)!.forget_password,style:AppStyles.bold14Primary.copyWith(
                                   decoration: TextDecoration.underline,
                                   decorationColor: AppColors.primaryLight
                               ),),
                             ],
                           )
                       ),
                       SizedBox(height: height*0.02,),
                       CustomButtom(
                         text:AppLocalizations.of(context)!.login,
                         onPressed: (){
                           login();
                         },
                       ),
                       SizedBox(height: height*0.02,),
                       Row(
                         mainAxisAlignment: MainAxisAlignment.center,
                         children: [
                           Text(AppLocalizations.of(context)!.dont_have_account,style:AppStyles.bold14Black),
                           InkWell(
                             onTap: (){
                               Navigator.pushNamed(context, AppRoutes.registerRouteName);
                             },
                             child:Text(AppLocalizations.of(context)!.create_account,style:AppStyles.bold14Primary.copyWith(
                                 decoration: TextDecoration.underline,
                                 decorationColor: AppColors.primaryLight
                             ),)
                             ,
                           )
                         ],
                       ),
                       SizedBox(height: height*0.02,),
                       Row(
                         children: [
                           Expanded(
                               child: Divider(
                                 thickness: 2,
                                 indent: width*0.06,
                                 endIndent: width*0.04,
                                 color: AppColors.primaryLight,)),
                           Text(AppLocalizations.of(context)!.or,style:AppStyles.medium16Primary,),
                           Expanded(
                               child: Divider(
                                 thickness: 2,
                                 indent: width*0.04,
                                 endIndent: width*0.06,
                                 color: AppColors.primaryLight,)),
                         ],
                       ),
                       SizedBox(height: height*0.02,),
                       CustomButtom(
                         onPressed: (){},
                         text:AppLocalizations.of(context)!.login_with_google,
                         textStyle:AppStyles.medium16Primary,
                         backgroundColor: AppColors.whiteBgColor,
                         mainAxisAlignment: MainAxisAlignment.center,
                         icon: true,
                         iconWidget: Image.asset(AppAssets.iconGoogle),
                       )
                     ],

                   ))

             ],
           ),
         ),
       ),
     )
    );
  }

  void login()async{
    if(formKey.currentState?.validate()==true){
      DialogUtils.showLoading(context: context, loadingText: 'Loading...');
      try {
        final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
            email: emailController.text,
            password: passwordController.text
        );
        var user=await FirebaseUtils.readUserFromFireStore(credential.user?.uid??'');
        if(user==null){
        return;
        }
        var userProvider=Provider.of<UserProvider>(context,listen:false);
        userProvider.updateUser(user);
        var eventListProvider=Provider.of<EventListProvider>(context,listen: false);
        eventListProvider.changeSelectedIndex(0, userProvider.currentUser!.id);
        eventListProvider.getAllFavEvent(userProvider.currentUser!.id);
        DialogUtils.hideLoading(context: context);
        DialogUtils.showMsg(
            context: context,
            msg:'Login Successfully',
          title: 'Success',
          posActionName:'OK' ,
          posAction: (){
            Navigator.pushReplacementNamed(context, AppRoutes.homeRouteName);
          }
        );
      } on FirebaseAuthException catch (e) {
      if (e.code == 'network-request-failed') {
          DialogUtils.hideLoading(context: context);
          DialogUtils.showMsg(context: context, msg: 'A network error (such as timeout, interrupted connection or unreachable host)');
        }
        else if (e.code == 'invalid-credential') {
          DialogUtils.hideLoading(context: context);
          DialogUtils.showMsg(context: context, msg: 'The supplied auth credential is incorrect, malformed or has expired');
        }
      }catch(e){
        DialogUtils.hideLoading(context: context);
        DialogUtils.showMsg(context: context, msg: e.toString());
      }
    }
  }
}
