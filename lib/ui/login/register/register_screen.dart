
import 'package:event/firebase_utils.dart';
import 'package:event/model/my_user.dart';
import 'package:event/utils/app_assets.dart';
import 'package:event/utils/app_colors.dart';
import 'package:event/utils/app_styles.dart';
import 'package:event/utils/dialog_utils.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import '../../../providers/user_provider.dart';
import '../../../utils/app_routes.dart';
import '../../home/tabs/widgets/custom_buttom.dart';
import '../../home/tabs/widgets/custom_txt_form.dart';

class RegisterScreen extends StatefulWidget {
  RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  TextEditingController emailController=TextEditingController();

  TextEditingController nameController=TextEditingController();

  TextEditingController passwordController=TextEditingController();

  TextEditingController rePasswordController=TextEditingController();

  var formKey=GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: Text(AppLocalizations.of(context)!.register,style: AppStyles.bold20Black,),
      ),
        body:SingleChildScrollView(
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
                          prefixIcon:Image.asset(AppAssets.iconName),
                          hintText:AppLocalizations.of(context)!.name,
                          controller:nameController,
                          validator: (text){
                            if(text==null || text.trim().isEmpty){
                              return AppLocalizations.of(context)!.please_enter_name;
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: height*0.02,),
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
                        CustomTxtForm(
                          prefixIcon:Image.asset(AppAssets.iconPassword),
                          hintText:AppLocalizations.of(context)!.re_password,
                          suffixIcon: Image.asset(AppAssets.iconSuffix),
                          controller:rePasswordController,
                          obscureText: true,
                          validator: (text){
                            if(text==null || text.trim().isEmpty){
                              return AppLocalizations.of(context)!.please_enter_password;
                            }
                            if(text.length<6){
                              return AppLocalizations.of(context)!.please_must_be_at_least_character ;
                            }
                            if(passwordController.text!=rePasswordController.text){
                              return AppLocalizations.of(context)!.re_password_doesnt_match_password;
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: height*0.02,),
                        CustomButtom(
                          text:AppLocalizations.of(context)!.create_account,
                          onPressed: (){
                            register();
                          },
                        ),
                        SizedBox(height: height*0.02,),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(AppLocalizations.of(context)!.already_have_account,style:AppStyles.bold14Black),
                            InkWell(
                              onTap: (){
                                Navigator.pop(context);
                              },
                              child: Text(AppLocalizations.of(context)!.login,style:AppStyles.bold14Primary.copyWith(
                                  decoration: TextDecoration.underline,
                                  decorationColor: AppColors.primaryLight
                              ),),
                            )

                          ],
                        ),

                      ],

                    ))

              ],
            ),
          ),
        )
    );
  }

  void register()async{
    if(formKey.currentState?.validate()==true){
      DialogUtils.showLoading(context: context, loadingText: 'Loading...');
      try {
        final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: emailController.text,
          password: passwordController.text,
        );
        MyUser myUser=MyUser(
            id:credential.user?.uid??'',
            name: nameController.text,
            email: emailController.text
        );
        await FirebaseUtils.addUserToFireStore(myUser);
        var userProvider=Provider.of<UserProvider>(context,listen:false);
        userProvider.updateUser(myUser);
        DialogUtils.hideLoading(context: context);
        DialogUtils.showMsg(
            context: context,
            msg: 'Register Successfully',
            title: 'Success',
            posActionName: 'OK',
          posAction: (){
            Navigator.pushNamedAndRemoveUntil(context, AppRoutes.homeRouteName,(route) => false,);
          }
        );
        print('register successfully');
        print('id:${credential.user?.uid??''}');
      } on FirebaseAuthException catch (e) {
        if (e.code == 'weak-password') {
          DialogUtils.hideLoading(context: context);
          DialogUtils.showMsg(context: context, msg:'The password provided is too weak.');
          print('The password provided is too weak.');
        } else if (e.code == 'email-already-in-use') {
          DialogUtils.hideLoading(context: context);
          DialogUtils.showMsg(context: context, msg: 'The account already exists for that email.');
          print('The account already exists for that email.');
        }else if (e.code == 'network-request-failed') {
          DialogUtils.hideLoading(context: context);
          DialogUtils.showMsg(context: context, msg: 'A network error (such as timeout, interrupted connection or unreachable host)');
        }
      } catch (e) {
        DialogUtils.hideLoading(context: context);
        DialogUtils.showMsg(context: context, msg: e.toString());
        print(e);
      }
    }
  }
}
