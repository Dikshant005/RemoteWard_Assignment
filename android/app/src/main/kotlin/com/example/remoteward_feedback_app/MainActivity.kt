
package com.example.remoteward_feedback_app

import android.content.ContentValues
import android.os.Build
import android.provider.MediaStore
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterFragmentActivity() {

    private val channelName =
        "com.example.remoteward_feedback_app/downloads"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            channelName
        ).setMethodCallHandler { call, result ->

            if (call.method != "saveCsv" && call.method != "saveMedia") {
                result.notImplemented()
                return@setMethodCallHandler
            }

            if (Build.VERSION.SDK_INT < Build.VERSION_CODES.Q) {
                result.error(
                    "UNSUPPORTED_ANDROID_VERSION",
                    "Media export requires Android 10 or later.",
                    null
                )
                return@setMethodCallHandler
            }

            try {
                val fileName = call.argument<String>("fileName")
                    ?: throw IllegalArgumentException("Missing file name")

                val bytes = call.argument<ByteArray>("bytes")
                    ?: throw IllegalArgumentException("Missing file data")

                val isMedia = call.method == "saveMedia"

                val mimeType = if (isMedia) {
                    call.argument<String>("mimeType")
                        ?: throw IllegalArgumentException("Missing MIME type")
                } else {
                    "text/csv"
                }

                val relativePath = if (isMedia) {
                    "Download/RemoteWard/Media"
                } else {
                    "Download/RemoteWard"
                }

                val values = ContentValues().apply {
                    put(MediaStore.Downloads.DISPLAY_NAME, fileName)
                    put(MediaStore.Downloads.MIME_TYPE, mimeType)
                    put(MediaStore.Downloads.RELATIVE_PATH, relativePath)
                    put(MediaStore.Downloads.IS_PENDING, 1)
                }

                val resolver = contentResolver

                val uri = resolver.insert(
                    MediaStore.Downloads.EXTERNAL_CONTENT_URI,
                    values
                ) ?: throw Exception("Could not create exported file")

                try {
                    resolver.openOutputStream(uri)?.use { output ->
                        output.write(bytes)
                        output.flush()
                    } ?: throw Exception("Could not write exported file")

                    val completedValues = ContentValues().apply {
                        put(MediaStore.Downloads.IS_PENDING, 0)
                    }

                    resolver.update(uri, completedValues, null, null)

                    result.success("$relativePath/$fileName")
                } catch (exception: Exception) {
                    resolver.delete(uri, null, null)
                    throw exception
                }
            } catch (exception: Exception) {
                result.error(
                    "FILE_EXPORT_FAILED",
                    exception.message ?: "File export failed",
                    null
                )
            }
        }
    }
}
