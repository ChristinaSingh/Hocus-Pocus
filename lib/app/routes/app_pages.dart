import 'package:get/get.dart';

import '../modules/AgreeTerms/bindings/agree_terms_binding.dart';
import '../modules/AgreeTerms/views/agree_terms_view.dart';
import '../modules/CoffeeRitual/bindings/coffee_ritual_binding.dart';
import '../modules/CoffeeRitual/views/coffee_ritual_view.dart';
import '../modules/CreateNewPassword/bindings/create_new_password_binding.dart';
import '../modules/CreateNewPassword/views/create_new_password_view.dart';
import '../modules/Dreams/bindings/dreams_binding.dart';
import '../modules/Dreams/views/dreams_view.dart';
import '../modules/FirstChooseLanguage/bindings/first_choose_language_binding.dart';
import '../modules/FirstChooseLanguage/views/first_choose_language_view.dart';
import '../modules/Fortune/bindings/fortune_binding.dart';
import '../modules/Fortune/views/fortune_view.dart';
import '../modules/HelpCenter/bindings/help_center_binding.dart';
import '../modules/HelpCenter/views/help_center_view.dart';
import '../modules/HistoryScreen/bindings/history_screen_binding.dart';
import '../modules/HistoryScreen/views/history_screen_view.dart';
import '../modules/KatingFortune/bindings/kating_fortune_binding.dart';
import '../modules/KatingFortune/views/kating_fortune_view.dart';
import '../modules/Language/bindings/language_binding.dart';
import '../modules/Language/views/language_view.dart';
import '../modules/Login/bindings/login_binding.dart';
import '../modules/Login/views/login_view.dart';
import '../modules/MysticalAmbience/bindings/mystical_ambience_binding.dart';
import '../modules/MysticalAmbience/views/mystical_ambience_view.dart';
import '../modules/NavBar/bindings/nav_bar_binding.dart';
import '../modules/NavBar/views/nav_bar_view.dart';
import '../modules/Notifications/bindings/notifications_binding.dart';
import '../modules/Notifications/views/notifications_view.dart';
import '../modules/PasswordReset/bindings/password_reset_binding.dart';
import '../modules/PasswordReset/views/password_reset_view.dart';
import '../modules/PrivacyPolicy/bindings/privacy_policy_binding.dart';
import '../modules/PrivacyPolicy/views/privacy_policy_view.dart';
import '../modules/ReadingFocus/bindings/reading_focus_binding.dart';
import '../modules/ReadingFocus/views/reading_focus_view.dart';
import '../modules/SettingScreen/bindings/setting_screen_binding.dart';
import '../modules/SettingScreen/views/setting_screen_view.dart';
import '../modules/SignUp/bindings/sign_up_binding.dart';
import '../modules/SignUp/views/sign_up_view.dart';
import '../modules/TarotFortune/bindings/tarot_fortune_binding.dart';
import '../modules/TarotFortune/views/tarot_fortune_view.dart';
import '../modules/TokensScreen/bindings/tokens_screen_binding.dart';
import '../modules/TokensScreen/views/tokens_screen_view.dart';
import '../modules/Update_profile/bindings/update_profile_binding.dart';
import '../modules/Update_profile/views/update_profile_view.dart';
import '../modules/VerifyAccount/bindings/verify_account_binding.dart';
import '../modules/VerifyAccount/views/verify_account_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/splash/bindings/splash_binding.dart';
import '../modules/splash/views/splash_view.dart';
import '../modules/welcome/bindings/welcome_binding.dart';
import '../modules/welcome/views/welcome_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.SPLASH,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: _Paths.WELCOME,
      page: () => const WelcomeView(),
      binding: WelcomeBinding(),
    ),
    GetPage(
      name: _Paths.AGREE_TERMS,
      page: () => const AgreeTermsView(),
      binding: AgreeTermsBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.SIGN_UP,
      page: () => const SignUpView(),
      binding: SignUpBinding(),
    ),
    GetPage(
      name: _Paths.PASSWORD_RESET,
      page: () => const PasswordResetView(),
      binding: PasswordResetBinding(),
    ),
    GetPage(
      name: _Paths.VERIFY_ACCOUNT,
      page: () => const VerifyAccountView(),
      binding: VerifyAccountBinding(),
    ),
    GetPage(
      name: _Paths.CREATE_NEW_PASSWORD,
      page: () => const CreateNewPasswordView(),
      binding: CreateNewPasswordBinding(),
    ),
    GetPage(
      name: _Paths.NAV_BAR,
      page: () => const NavBarView(),
      binding: NavBarBinding(),
    ),
    GetPage(
      name: _Paths.HISTORY_SCREEN,
      page: () => const HistoryScreenView(),
      binding: HistoryScreenBinding(),
    ),
    GetPage(
      name: _Paths.TOKENS_SCREEN,
      page: () => const TokensScreenView(),
      binding: TokensScreenBinding(),
    ),
    GetPage(
      name: _Paths.SETTING_SCREEN,
      page: () => const SettingScreenView(),
      binding: SettingScreenBinding(),
    ),
    GetPage(
      name: _Paths.LANGUAGE,
      page: () => const LanguageView(),
      binding: LanguageBinding(),
    ),
    GetPage(
      name: _Paths.MYSTICAL_AMBIENCE,
      page: () => const MysticalAmbienceView(),
      binding: MysticalAmbienceBinding(),
    ),
    GetPage(
      name: _Paths.PRIVACY_POLICY,
      page: () => const PrivacyPolicyView(),
      binding: PrivacyPolicyBinding(),
    ),
    GetPage(
      name: _Paths.HELP_CENTER,
      page: () => const HelpCenterView(),
      binding: HelpCenterBinding(),
    ),
    GetPage(
      name: _Paths.READING_FOCUS,
      page: () => const ReadingFocusView(),
      binding: ReadingFocusBinding(),
    ),
    GetPage(
      name: _Paths.TAROT_FORTUNE,
      page: () => const TarotFortuneView(),
      binding: TarotFortuneBinding(),
    ),
    GetPage(
      name: _Paths.COFFEE_RITUAL,
      page: () => const CoffeeRitualView(),
      binding: CoffeeRitualBinding(),
    ),
    GetPage(
      name: _Paths.FORTUNE,
      page: () => const FortuneView(),
      binding: FortuneBinding(),
    ),
    GetPage(
      name: _Paths.KATING_FORTUNE,
      page: () => const KatingFortuneView(),
      binding: KatingFortuneBinding(),
    ),
    GetPage(
      name: _Paths.DREAMS,
      page: () => const DreamsView(),
      binding: DreamsBinding(),
    ),
    GetPage(
      name: _Paths.UPDATE_PROFILE,
      page: () => const UpdateProfileView(),
      binding: UpdateProfileBinding(),
    ),
    GetPage(
      name: _Paths.NOTIFICATIONS,
      page: () => const NotificationsView(),
      binding: NotificationsBinding(),
    ),
    GetPage(
      name: _Paths.FIRST_CHOOSE_LANGUAGE,
      page: () => const FirstChooseLanguageView(),
      binding: FirstChooseLanguageBinding(),
    ),
  ];
}
