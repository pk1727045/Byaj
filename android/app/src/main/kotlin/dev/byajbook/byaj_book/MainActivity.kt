package dev.byajbook.byaj_book

import android.app.Activity
import android.content.Intent
import androidx.core.content.FileProvider
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File

class MainActivity : FlutterFragmentActivity() {
    private var pendingShare: MethodChannel.Result? = null
    private val shareRequest = 42017

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "byaj/whatsapp_pdf")
            .setMethodCallHandler { call, result ->
                if (call.method != "share") {
                    result.notImplemented()
                } else if (pendingShare != null) {
                    result.success(false)
                } else {
                    val path = call.argument<String>("path")
                    val number = call.argument<String>("number")
                    try {
                        val file = File(path ?: "").canonicalFile
                        val cache = cacheDir.canonicalFile
                        if (number == null || !Regex("91[0-9]{10}").matches(number) ||
                            !file.isFile || !file.path.startsWith(cache.path + File.separator)) {
                            result.success(false)
                            return@setMethodCallHandler
                        }
                        val uri = FileProvider.getUriForFile(this, "$packageName.byaj.fileprovider", file)
                        var launched = false
                        for (target in listOf("com.whatsapp", "com.whatsapp.w4b")) {
                            val intent = Intent(Intent.ACTION_SEND).apply {
                                type = "application/pdf"
                                setPackage(target)
                                putExtra(Intent.EXTRA_STREAM, uri)
                                putExtra("jid", "$number@s.whatsapp.net")
                                addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
                            }
                            try {
                                if (intent.resolveActivity(packageManager) != null) {
                                    pendingShare = result
                                    startActivityForResult(intent, shareRequest)
                                    launched = true
                                    break
                                }
                            } catch (_: Exception) {
                                pendingShare = null
                            }
                        }
                        if (!launched) result.success(false)
                    } catch (_: Exception) {
                        pendingShare = null
                        result.success(false)
                    }
                }
            }
    }

    @Deprecated("Deprecated in Android")
    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        if (requestCode == shareRequest) {
            // WhatsApp may return RESULT_CANCELED after a successful share; the
            // launch itself is the reliable handoff signal, not its result code.
            pendingShare?.success(true)
            pendingShare = null
        }
    }
}
