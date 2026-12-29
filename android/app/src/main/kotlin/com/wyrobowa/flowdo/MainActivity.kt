package com.wyrobowa.flowdo

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "com.wyrobowa.flowdo/widget",
        ).setMethodCallHandler { call, result ->
            val json = call.arguments as? String
            if (call.method == "update" && json != null) {
                FlowdoWidget.save(applicationContext, json)
                result.success(null)
            } else {
                result.notImplemented()
            }
        }
    }
}
