package com.fridgefriend.app.app

import android.app.LocaleManager
import android.os.Build
import android.os.LocaleList
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    // Android 13+ keeps a per-app language that the user can also change in the
    // system settings. Dart reads and writes it here so both stay in sync.
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "fridgefriend/app_locale")
            .setMethodCallHandler { call, result ->
                val supported = Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU
                if (call.method == "isSupported") {
                    result.success(supported)
                    return@setMethodCallHandler
                }
                if (!supported) {
                    result.success(null) // no per-app language before Android 13
                    return@setMethodCallHandler
                }
                val manager = getSystemService(LocaleManager::class.java)
                when (call.method) {
                    "get" -> result.success(manager.applicationLocales.get(0)?.language)
                    "set" -> {
                        val tag = call.arguments as String?
                        manager.applicationLocales =
                            if (tag == null) LocaleList.getEmptyLocaleList()
                            else LocaleList.forLanguageTags(tag)
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }
    }
}
