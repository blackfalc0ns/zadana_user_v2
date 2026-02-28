import 'package:dio/dio.dart';
import 'package:multivendorsapp/core/storage/preferences.dart';
import 'package:multivendorsapp/core/constants/keys.dart';
import 'package:multivendorsapp/core/localization/supported_locales.dart';

/// ─────────────────────────────────────────────────────────────
/// Sends the current app language in headers so the backend
/// can return localised content.
/// ─────────────────────────────────────────────────────────────
class LangInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final langCode =
        Preferences.getString(StorageKeys.languageCode) ??
        SupportedLocales.defaultLocale.languageCode;

    options.headers['Accept-Language'] = langCode;
    // Some backends use a custom header:
    options.headers['X-Lang'] = langCode;

    handler.next(options);
  }
}
