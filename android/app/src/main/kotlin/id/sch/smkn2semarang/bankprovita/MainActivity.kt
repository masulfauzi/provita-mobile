package id.sch.smkn2semarang.bankprovita

import android.net.Uri
import android.view.WindowManager
import androidx.activity.result.contract.ActivityResultContracts
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.IOException
import kotlin.concurrent.thread

// FlutterFragmentActivity diwajibkan oleh local_auth.
class MainActivity : FlutterFragmentActivity() {
    private var simpanResult: MethodChannel.Result? = null
    private var simpanBytes: ByteArray? = null

    // Dialog "Simpan sebagai" milik sistem; tidak butuh izin penyimpanan.
    private val pilihLokasi =
        registerForActivityResult(ActivityResultContracts.CreateDocument("application/pdf"), ::tulisPdf)

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val messenger = flutterEngine.dartExecutor.binaryMessenger
        // Channel untuk memblokir screenshot / rekam layar di halaman sensitif (password, saldo).
        MethodChannel(messenger, "bank_provita/secure").setMethodCallHandler { call, result ->
            when (call.method) {
                "enable" -> {
                    window.addFlags(WindowManager.LayoutParams.FLAG_SECURE)
                    result.success(null)
                }
                "disable" -> {
                    window.clearFlags(WindowManager.LayoutParams.FLAG_SECURE)
                    result.success(null)
                }
                else -> result.notImplemented()
            }
        }
        MethodChannel(messenger, "bank_provita/files").setMethodCallHandler { call, result ->
            val nama = call.argument<String>("nama")
            val bytes = call.argument<ByteArray>("bytes")
            when {
                call.method != "simpanPdf" -> result.notImplemented()
                nama == null || bytes == null || simpanResult != null ->
                    result.error("TIDAK_VALID", "Permintaan simpan tidak valid", null)
                else -> {
                    simpanResult = result
                    simpanBytes = bytes
                    try {
                        pilihLokasi.launch(nama)
                    } catch (e: android.content.ActivityNotFoundException) {
                        simpanResult = null
                        simpanBytes = null
                        result.error("TIDAK_DIDUKUNG", "Tidak ada aplikasi penyimpanan", null)
                    }
                }
            }
        }
    }

    private fun tulisPdf(uri: Uri?) {
        val result = simpanResult ?: return
        val bytes = simpanBytes
        simpanResult = null
        simpanBytes = null
        if (uri == null || bytes == null) {
            result.success(false)
            return
        }
        // Lokasi bisa berupa penyimpanan awan, jadi jangan menulis di main thread.
        thread {
            val berhasil = try {
                contentResolver.openOutputStream(uri)?.use { it.write(bytes) } != null
            } catch (e: IOException) {
                false
            } catch (e: SecurityException) {
                false
            }
            runOnUiThread {
                if (berhasil) result.success(true) else result.error("GAGAL_TULIS", "Gagal menulis file", null)
            }
        }
    }
}
