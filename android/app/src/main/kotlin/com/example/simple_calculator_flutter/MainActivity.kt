package com.example.shilpa_kala_flutter

import android.content.Intent
import android.net.Uri
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.net.URLEncoder

class














MainActivity : FlutterActivity() {
    private val channelName = "shilpa_kala/enquiry"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            channelName
        ).setMethodCallHandler { call, result ->
            if (call.method != "openWhatsApp") {
                result.notImplemented()
                return@setMethodCallHandler
            }

            val phone = call.argument<String>("phone") ?: ""
            val message = call.argument<String>("message") ?: ""

            try {
                val encodedMessage = URLEncoder.encode(message, "UTF-8")
                val uri = Uri.parse("https://wa.me/$phone?text=$encodedMessage")
                val intent = Intent(Intent.ACTION_VIEW, uri)
                startActivity(intent)
                result.success(null)
            } catch (exception: Exception) {
                result.error(
                    "WHATSAPP_OPEN_FAILED",
                    exception.localizedMessage,
                    null
                )
            }
        }
    }
}
