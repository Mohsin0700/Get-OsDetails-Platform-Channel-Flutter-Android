package com.example.osdetails
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import androidx.annotation.NonNull
import java.util.HashMap
import android.content.Context
import android.content.ContextWrapper
import android.content.Intent
import android.content.IntentFilter
import android.os.BatteryManager
import android.os.Build.VERSION
import android.os.Build.VERSION_CODES



class MainActivity : FlutterActivity(){
    private val CHANNEL = "com.example.osdetails/osd"
    
    override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler {
            call, result ->
            if(call.method == "getOsDetails") {
                val osDetails = getOsDetails()
                result.success(osDetails)
            } else {
                result.notImplemented()
            }
        }
    }
    private fun getOsDetails():Map<String, String> {
            val osDetails = HashMap<String, String>()
            osDetails["title"] = "OS Details"
            osDetails["osVersion"] = android.os.Build.VERSION.RELEASE ?: "Unknown"
            osDetails["sdkInt"] = android.os.Build.VERSION.SDK_INT.toString()
            osDetails["device"] = android.os.Build.DEVICE ?: "Unknown"
            osDetails["model"] = android.os.Build.MODEL ?: "Unknown"
            osDetails["product"] = android.os.Build.PRODUCT ?: "Unknown"
            return osDetails
    }
}
