package dev.belorenzo.localsongs

import android.app.UiModeManager
import android.content.ActivityNotFoundException
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.content.res.Configuration
import android.media.audiofx.AudioEffect
import android.os.Build
import android.provider.Settings
import android.view.WindowManager
import com.ryanheise.audioservice.AudioServiceActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodChannel

class MainActivity : AudioServiceActivity() {
    private val EQUALIZER_CHANNEL = "dev.belorenzo.localsongs/system_equalizer"
    private val CAR_MODE_CHANNEL = "dev.belorenzo.localsongs/car_mode"
    private val CAR_MODE_EVENTS_CHANNEL = "dev.belorenzo.localsongs/car_mode_events"

    private var carModeReceiver: BroadcastReceiver? = null

    private fun isCurrentlyInCarMode(): Boolean {
        val uiModeManager = getSystemService(Context.UI_MODE_SERVICE) as? UiModeManager
        return uiModeManager?.currentModeType == Configuration.UI_MODE_TYPE_CAR
    }

    private fun unregisterCarModeReceiver() {
        val receiver = carModeReceiver ?: return
        try {
            unregisterReceiver(receiver)
        } catch (_: Exception) {
        }
        carModeReceiver = null
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        val messenger = flutterEngine.dartExecutor.binaryMessenger

        MethodChannel(messenger, EQUALIZER_CHANNEL).setMethodCallHandler { call, result ->
            if (call.method == "openEqualizer") {
                val sessionId = call.argument<Int>("sessionId") ?: 0

                // Notifica ai motori DSP/equalizzatori in background l'apertura della sessione audio
                if (sessionId != 0) {
                    val sessionIntent = Intent(AudioEffect.ACTION_OPEN_AUDIO_EFFECT_CONTROL_SESSION).apply {
                        putExtra(AudioEffect.EXTRA_AUDIO_SESSION, sessionId)
                        putExtra(AudioEffect.EXTRA_PACKAGE_NAME, packageName)
                        putExtra(AudioEffect.EXTRA_CONTENT_TYPE, AudioEffect.CONTENT_TYPE_MUSIC)
                    }
                    sendBroadcast(sessionIntent)
                }

                // Tenta prima di aprire il pannello equalizzatore dedicato di sistema / app (MusicFX, Dolby, Wavelet, ecc.)
                val panelIntent = Intent(AudioEffect.ACTION_DISPLAY_AUDIO_EFFECT_CONTROL_PANEL).apply {
                    if (sessionId != 0) {
                        putExtra(AudioEffect.EXTRA_AUDIO_SESSION, sessionId)
                    }
                    putExtra(AudioEffect.EXTRA_PACKAGE_NAME, packageName)
                    putExtra(AudioEffect.EXTRA_CONTENT_TYPE, AudioEffect.CONTENT_TYPE_MUSIC)
                    addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                }

                try {
                    startActivity(panelIntent)
                    result.success(true)
                } catch (e: ActivityNotFoundException) {
                    // Fallback per Pixel / AOSP che non hanno MusicFX di serie: apri le impostazioni audio di sistema
                    try {
                        val soundSettingsIntent = Intent(Settings.ACTION_SOUND_SETTINGS).apply {
                            addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                        }
                        startActivity(soundSettingsIntent)
                        result.success(true)
                    } catch (fallbackEx: Exception) {
                        result.success(false)
                    }
                } catch (e: Exception) {
                    result.success(false)
                }
            } else {
                result.notImplemented()
            }
        }

        MethodChannel(messenger, CAR_MODE_CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "setKeepScreenOn" -> {
                    val enabled = call.argument<Boolean>("enabled") ?: false
                    runOnUiThread {
                        if (enabled) {
                            window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
                        } else {
                            window.clearFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
                        }
                    }
                    result.success(true)
                }
                "isInCarMode" -> result.success(isCurrentlyInCarMode())
                else -> result.notImplemented()
            }
        }

        EventChannel(messenger, CAR_MODE_EVENTS_CHANNEL).setStreamHandler(
            object : EventChannel.StreamHandler {
                override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
                    unregisterCarModeReceiver()
                    val receiver = object : BroadcastReceiver() {
                        override fun onReceive(context: Context?, intent: Intent?) {
                            when (intent?.action) {
                                UiModeManager.ACTION_ENTER_CAR_MODE -> events?.success(true)
                                UiModeManager.ACTION_EXIT_CAR_MODE -> events?.success(false)
                            }
                        }
                    }
                    val filter = IntentFilter().apply {
                        addAction(UiModeManager.ACTION_ENTER_CAR_MODE)
                        addAction(UiModeManager.ACTION_EXIT_CAR_MODE)
                    }
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                        registerReceiver(receiver, filter, Context.RECEIVER_EXPORTED)
                    } else {
                        @Suppress("DEPRECATION")
                        registerReceiver(receiver, filter)
                    }
                    carModeReceiver = receiver
                    if (isCurrentlyInCarMode()) {
                        events?.success(true)
                    }
                }

                override fun onCancel(arguments: Any?) {
                    unregisterCarModeReceiver()
                }
            }
        )
    }

    override fun onDestroy() {
        unregisterCarModeReceiver()
        super.onDestroy()
    }
}
