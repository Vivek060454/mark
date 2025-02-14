package com.kspl.mark_app

import android.os.Bundle
import android.view.WindowManager
import io.flutter.embedding.android.FlutterActivity
class MainActivity: FlutterActivity()

//class MainActivity : FlutterActivity() {
//
//    override fun onCreate(savedInstanceState: Bundle?) {
//        super.onCreate(savedInstanceState)
//
//        // Apply FLAG_SECURE to block screenshots and recent apps content
//        window.setFlags(
//                WindowManager.LayoutParams.FLAG_SECURE,
//                WindowManager.LayoutParams.FLAG_SECURE
//        )
//    }
//
//    // Re-apply FLAG_SECURE when the app comes back to the foreground
//    override fun onResume() {
//        super.onResume()
//
//        // Apply the FLAG_SECURE flag again when the app is resumed
//        window.setFlags(
//                WindowManager.LayoutParams.FLAG_SECURE,
//                WindowManager.LayoutParams.FLAG_SECURE
//        )
//    }
//
//    // Clear the FLAG_SECURE when the app is paused (optional for specific behavior)
//    override fun onPause() {
//        super.onPause()
//        // Optionally, clear the FLAG_SECURE flag if you want to allow screenshots/content visibility
//        //window.clearFlags(WindowManager.LayoutParams.FLAG_SECURE)
//        window.setFlags(
//                WindowManager.LayoutParams.FLAG_SECURE,
//                WindowManager.LayoutParams.FLAG_SECURE
//        )
//    }
//
//    // Ensure FLAG_SECURE is maintained when switching apps or returning from the background
//    override fun onStop() {
//        super.onStop()
//
//        // Reapply FLAG_SECURE when the app goes into the background or switching apps
//        window.setFlags(
//                WindowManager.LayoutParams.FLAG_SECURE,
//                WindowManager.LayoutParams.FLAG_SECURE
//        )
//    }
//}