package com.medvault.med_vault

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import android.app.ActivityManager
import android.content.Context
import android.graphics.Bitmap
import android.graphics.Rect
import android.graphics.pdf.PdfRenderer
import android.os.ParcelFileDescriptor
import java.io.ByteArrayOutputStream
import java.io.File

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "com.medvault.health_vault/device")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "memoryInfo" -> {
                        val manager = getSystemService(Context.ACTIVITY_SERVICE) as ActivityManager
                        val memory = ActivityManager.MemoryInfo()
                        manager.getMemoryInfo(memory)
                        result.success(mapOf("totalBytes" to memory.totalMem, "availableBytes" to memory.availMem))
                    }
                    "renderPdfPage" -> renderPdf(call.argument<ByteArray>("bytes"), call.argument<Int>("page") ?: 0, result)
                    else -> result.notImplemented()
                }
            }
    }

    private fun renderPdf(bytes: ByteArray?, pageIndex: Int, result: MethodChannel.Result) {
        if (bytes == null) {
            result.error("invalid_pdf", "Missing PDF bytes", null)
            return
        }
        val temporary = File(cacheDir, "source-preview.pdf")
        try {
            temporary.writeBytes(bytes)
            val descriptor = ParcelFileDescriptor.open(temporary, ParcelFileDescriptor.MODE_READ_ONLY)
            val renderer = PdfRenderer(descriptor)
            if (pageIndex !in 0 until renderer.pageCount) {
                renderer.close()
                descriptor.close()
                result.error("invalid_page", "PDF page is out of range", null)
                return
            }
            val page = renderer.openPage(pageIndex)
            val scale = minOf(1400f / page.width, 1800f / page.height, 2f)
            val bitmap = Bitmap.createBitmap((page.width * scale).toInt(), (page.height * scale).toInt(), Bitmap.Config.ARGB_8888)
            page.render(bitmap, Rect(0, 0, bitmap.width, bitmap.height), null, PdfRenderer.Page.RENDER_MODE_FOR_DISPLAY)
            val output = ByteArrayOutputStream()
            bitmap.compress(Bitmap.CompressFormat.PNG, 100, output)
            val response = mapOf("png" to output.toByteArray(), "pageCount" to renderer.pageCount)
            page.close()
            renderer.close()
            descriptor.close()
            result.success(response)
        } catch (error: Exception) {
            result.error("pdf_preview_failed", error.message, null)
        } finally {
            temporary.delete()
        }
    }
}
