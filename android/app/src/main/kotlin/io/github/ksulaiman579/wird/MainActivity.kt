package io.github.ksulaiman579.wird

import android.content.Context
import android.hardware.GeomagneticField
import android.hardware.Sensor
import android.hardware.SensorEvent
import android.hardware.SensorEventListener
import android.hardware.SensorManager
import com.ryanheise.audioservice.AudioServiceActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodChannel
import android.content.pm.PackageInfo
import android.content.pm.PackageManager
import android.os.Build
import java.security.MessageDigest

// AudioServiceActivity (a FlutterActivity) shares the Flutter engine with
// the background recitation service.
class MainActivity : AudioServiceActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        EventChannel(flutterEngine.dartExecutor.binaryMessenger, "wird/heading")
            .setStreamHandler(HeadingStreamHandler(this))
        val haptics = HapticPlayer(this)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "wird/haptics")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "play" -> {
                        haptics.play(call.argument<String>("kind") ?: "tick",
                                     (call.argument<Double>("scale") ?: 1.0).toFloat())
                        result.success(null)
                    }
                    "rich" -> result.success(haptics.rich)
                    else -> result.notImplemented()
                }
            }
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "wird/apk")
            .setMethodCallHandler { call, result ->
                try {
                    when (call.method) {
                        "inspect" -> result.success(apkIdentity(call.argument<String>("path")))
                        "installed" -> result.success(apkIdentity(null))
                        else -> result.notImplemented()
                    }
                } catch (e: Exception) {
                    result.error("apk", e.message, null)
                }
            }
    }

    /**
     * Package name, version code and SHA-256 of the signing certificates, for
     * a downloaded APK ([path]) or for this installed app (null). Used to
     * refuse an update that is for another app, a downgrade, or signed by a
     * different key, before the system installer is opened.
     */
    @Suppress("DEPRECATION")
    private fun apkIdentity(path: String?): Map<String, Any?>? {
        val pm = packageManager
        val flags = if (Build.VERSION.SDK_INT >= 28) PackageManager.GET_SIGNING_CERTIFICATES
                    else PackageManager.GET_SIGNATURES
        val info: PackageInfo = (if (path == null) pm.getPackageInfo(packageName, flags)
                                 else pm.getPackageArchiveInfo(path, flags)) ?: return null
        val sigs = if (Build.VERSION.SDK_INT >= 28) {
            val si = info.signingInfo
            when {
                si == null -> emptyArray()
                si.hasMultipleSigners() -> si.apkContentsSigners
                else -> si.signingCertificateHistory
            }
        } else info.signatures ?: emptyArray()
        val md = MessageDigest.getInstance("SHA-256")
        val certs = sigs.map { s -> md.digest(s.toByteArray()).joinToString("") { "%02x".format(it) } }
        val code = if (Build.VERSION.SDK_INT >= 28) info.longVersionCode else info.versionCode.toLong()
        return mapOf("packageName" to info.packageName, "versionCode" to code, "certs" to certs)
    }
}

/**
 * Qibla compass heading (W2-002). Streams the device's TRUE heading in
 * degrees: fused rotation-vector azimuth (tilt-compensated by the OS) plus
 * the magnetic declination for the user's location from GeomagneticField
 * (World Magnetic Model), added exactly once. Also reports sensor accuracy
 * (0 unreliable … 3 high) so the UI can ask for calibration.
 * Listen arguments: {"lat": Double, "lon": Double}.
 */
class HeadingStreamHandler(context: Context) : EventChannel.StreamHandler, SensorEventListener {
    private val sensors = context.getSystemService(Context.SENSOR_SERVICE) as SensorManager
    private var sink: EventChannel.EventSink? = null
    private var declination = 0f
    private var accuracy = -1
    private val rotation = FloatArray(9)
    private val remapped = FloatArray(9)
    private val orientation = FloatArray(3)
    private var lastSent = 0L

    override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
        sink = events
        val args = arguments as? Map<*, *>
        val lat = (args?.get("lat") as? Number)?.toFloat()
        val lon = (args?.get("lon") as? Number)?.toFloat()
        declination = if (lat != null && lon != null) {
            GeomagneticField(lat, lon, 0f, System.currentTimeMillis()).declination
        } else 0f
        val sensor = sensors.getDefaultSensor(Sensor.TYPE_ROTATION_VECTOR)
            ?: sensors.getDefaultSensor(Sensor.TYPE_GEOMAGNETIC_ROTATION_VECTOR)
        if (sensor == null) {
            events?.error("NO_SENSOR", "No rotation vector sensor", null)
            return
        }
        sensors.registerListener(this, sensor, SensorManager.SENSOR_DELAY_UI)
        // Magnetometer only for its calibration accuracy.
        sensors.getDefaultSensor(Sensor.TYPE_MAGNETIC_FIELD)?.let {
            sensors.registerListener(this, it, SensorManager.SENSOR_DELAY_NORMAL)
        }
    }

    override fun onCancel(arguments: Any?) {
        sensors.unregisterListener(this)
        sink = null
    }

    override fun onSensorChanged(event: SensorEvent) {
        if (event.sensor.type == Sensor.TYPE_MAGNETIC_FIELD) {
            accuracy = event.accuracy
            return
        }
        val now = System.currentTimeMillis()
        if (now - lastSent < 50) return
        lastSent = now
        SensorManager.getRotationMatrixFromVector(rotation, event.values)
        // When the phone is held upright (screen facing the user), the
        // flat-phone azimuth is unstable; remap so the camera axis is used.
        val gz = rotation[8] // z-axis vertical component; ~1 when flat
        val matrix = if (kotlin.math.abs(gz) < 0.5f) {
            SensorManager.remapCoordinateSystem(rotation, SensorManager.AXIS_X, SensorManager.AXIS_Z, remapped)
            remapped
        } else rotation
        SensorManager.getOrientation(matrix, orientation)
        val magnetic = Math.toDegrees(orientation[0].toDouble())
        val trueHeading = ((magnetic + declination) % 360 + 360) % 360
        sink?.success(mapOf(
            "heading" to trueHeading,
            "accuracy" to accuracy,
            "declination" to declination.toDouble(),
        ))
    }

    override fun onAccuracyChanged(sensor: Sensor, acc: Int) {
        if (sensor.type == Sensor.TYPE_MAGNETIC_FIELD) accuracy = acc
    }
}

/**
 * Haptic vocabulary (brief: different feel per action, never a random buzz).
 * Android 11+ with primitive support: VibrationEffect.Composition (crisp
 * TICK / CLICK / THUD / QUICK_RISE at a chosen strength). Older phones: short
 * one-shot pulses at a fixed amplitude. Respects the phone's own
 * "Touch vibration" setting.
 */
class HapticPlayer(private val context: Context) {
    private val vibrator: android.os.Vibrator? =
        if (Build.VERSION.SDK_INT >= 31)
            (context.getSystemService(Context.VIBRATOR_MANAGER_SERVICE) as android.os.VibratorManager).defaultVibrator
        else @Suppress("DEPRECATION") (context.getSystemService(Context.VIBRATOR_SERVICE) as? android.os.Vibrator)

    private fun has(vararg p: Int): Boolean =
        Build.VERSION.SDK_INT >= 30 && vibrator?.areAllPrimitivesSupported(*p) == true

    val rich: Boolean get() = has(android.os.VibrationEffect.Composition.PRIMITIVE_CLICK,
                                  android.os.VibrationEffect.Composition.PRIMITIVE_TICK)

    private fun systemHapticsOn(): Boolean = try {
        android.provider.Settings.System.getInt(context.contentResolver,
            android.provider.Settings.System.HAPTIC_FEEDBACK_ENABLED, 1) != 0
    } catch (_: Exception) { true }

    fun play(kind: String, scale: Float) {
        val v = vibrator ?: return
        if (!v.hasVibrator() || scale <= 0f || !systemHapticsOn()) return
        val s = scale.coerceIn(0f, 1f)
        if (Build.VERSION.SDK_INT >= 30 && rich) {
            val c = android.os.VibrationEffect.startComposition()
            val tick = android.os.VibrationEffect.Composition.PRIMITIVE_TICK
            val click = android.os.VibrationEffect.Composition.PRIMITIVE_CLICK
            val thud = android.os.VibrationEffect.Composition.PRIMITIVE_THUD
            val rise = android.os.VibrationEffect.Composition.PRIMITIVE_QUICK_RISE
            val low = if (Build.VERSION.SDK_INT >= 31) android.os.VibrationEffect.Composition.PRIMITIVE_LOW_TICK else tick
            fun ok(p: Int) = has(p)
            when (kind) {
                "selection" -> c.addPrimitive(if (ok(low)) low else tick, 0.5f * s)
                "tick" -> c.addPrimitive(tick, 0.7f * s)
                "click" -> c.addPrimitive(click, 0.6f * s)
                "press" -> { if (ok(rise)) c.addPrimitive(rise, 0.5f * s); c.addPrimitive(click, 0.7f * s, 20) }
                "target" -> { c.addPrimitive(click, 0.9f * s); c.addPrimitive(click, 0.9f * s, 90) }
                "success" -> { c.addPrimitive(tick, 0.5f * s); c.addPrimitive(click, 0.7f * s, 70); c.addPrimitive(click, 1.0f * s, 90) }
                "wrong" -> c.addPrimitive(if (ok(thud)) thud else click, 0.6f * s)
                "error" -> { val p = if (ok(thud)) thud else click; c.addPrimitive(p, 0.7f * s); c.addPrimitive(p, 0.7f * s, 70) }
                else -> c.addPrimitive(tick, 0.6f * s)
            }
            try { v.vibrate(c.compose()); return } catch (_: Exception) {}
        }
        // Fallback: short pulses. Amplitude 1-255 where supported.
        val amp = (60 + 195 * s).toInt().coerceIn(1, 255)
        val (timings, amps) = when (kind) {
            "selection" -> longArrayOf(0, 8) to intArrayOf(0, amp / 2)
            "tick" -> longArrayOf(0, 12) to intArrayOf(0, amp * 2 / 3)
            "click" -> longArrayOf(0, 18) to intArrayOf(0, amp * 2 / 3)
            "press" -> longArrayOf(0, 25) to intArrayOf(0, amp)
            "target" -> longArrayOf(0, 25, 80, 25) to intArrayOf(0, amp, 0, amp)
            "success" -> longArrayOf(0, 15, 60, 30) to intArrayOf(0, amp / 2, 0, amp)
            "wrong" -> longArrayOf(0, 45) to intArrayOf(0, amp / 2)
            "error" -> longArrayOf(0, 30, 60, 30) to intArrayOf(0, amp / 2, 0, amp / 2)
            else -> longArrayOf(0, 12) to intArrayOf(0, amp / 2)
        }
        try {
            if (Build.VERSION.SDK_INT >= 26) v.vibrate(android.os.VibrationEffect.createWaveform(timings, amps, -1))
            else @Suppress("DEPRECATION") v.vibrate(timings, -1)
        } catch (_: Exception) {}
    }
}
