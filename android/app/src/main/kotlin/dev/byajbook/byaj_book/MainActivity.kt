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
    private val saveRequest = 42018
    private var pendingSave: MethodChannel.Result? = null
    private var pendingBytes: ByteArray? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "byaj/save_document")
            .setMethodCallHandler { call, result ->
                if (call.method != "save") {
                    result.notImplemented()
                } else if (pendingSave != null) {
                    result.error("busy", "A save is already in progress", null)
                } else {
                    val bytes = call.argument<ByteArray>("bytes")
                    val filename = call.argument<String>("fileName")
                    val mime = call.argument<String>("mimeType")
                    if (bytes == null || bytes.isEmpty() || filename.isNullOrBlank() || mime.isNullOrBlank()) {
                        result.error("invalid", "Invalid document", null)
                    } else {
                        try {
                            pendingSave = result
                            pendingBytes = bytes
                            val intent = Intent(Intent.ACTION_CREATE_DOCUMENT).apply {
                                addCategory(Intent.CATEGORY_OPENABLE)
                                type = mime
                                putExtra(Intent.EXTRA_TITLE, filename)
                            }
                            startActivityForResult(intent, saveRequest)
                        } catch (e: Exception) {
                            pendingSave = null
                            pendingBytes = null
                            result.error("save_failed", e.message, null)
                        }
                    }
                }
            }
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
        if (requestCode == saveRequest) {
            val result = pendingSave
            val bytes = pendingBytes
            pendingSave = null
            pendingBytes = null
            if (resultCode == Activity.RESULT_CANCELED) {
                result?.success(false)
            } else if (resultCode != Activity.RESULT_OK || data?.data == null || bytes == null) {
                result?.error("save_failed", "No document location was returned", null)
            } else {
                val uri = data.data!!
                Thread {
                    try {
                        val stream = contentResolver.openOutputStream(uri, "w")
                            ?: throw java.io.IOException("Unable to open document")
                        stream.use { it.write(bytes); it.flush() }
                        runOnUiThread { result?.success(true) }
                    } catch (e: Exception) {
                        runOnUiThread { result?.error("save_failed", e.message, null) }
                    }
                }.start()
            }
        }
        if (requestCode == shareRequest) {
            // WhatsApp may return RESULT_CANCELED after a successful share; the
            // launch itself is the reliable handoff signal, not its result code.
            pendingShare?.success(true)
            pendingShare = null
        }
    }
}
