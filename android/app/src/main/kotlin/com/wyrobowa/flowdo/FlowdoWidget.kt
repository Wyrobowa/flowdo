package com.wyrobowa.flowdo

import android.app.AlarmManager
import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.net.Uri
import android.os.Build
import android.os.SystemClock
import android.view.View
import android.widget.RemoteViews
import org.json.JSONArray
import org.json.JSONException
import org.json.JSONObject

/**
 * The home screen widget. The app hands it a list of moments, each saying what
 * to show from then on (see `lib/services/widget_service.dart`), and the widget
 * shows the latest one that has begun.
 */
class FlowdoWidget : AppWidgetProvider() {
    override fun onReceive(context: Context, intent: Intent) {
        when (intent.action) {
            ACTION_NEXT, Intent.ACTION_TIME_CHANGED -> refresh(context)
            else -> super.onReceive(context, intent)
        }
    }

    // Also runs after a reboot and an app update, which both drop the alarm.
    override fun onUpdate(context: Context, manager: AppWidgetManager, ids: IntArray) =
        refresh(context)

    override fun onDisabled(context: Context) = alarms(context).cancel(nextIntent(context))

    companion object {
        private const val ACTION_NEXT = "com.wyrobowa.flowdo.WIDGET_NEXT"
        private const val PREFS = "widget"
        private const val KEY = "moments"

        /** The ring empties in about this many steps, but no more often than [MIN_STEP_MS]. */
        private const val RING_STEPS = 60
        private const val MIN_STEP_MS = 15_000L
        private const val RING_PX = 360

        fun save(context: Context, json: String) {
            context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                .edit().putString(KEY, json).apply()
            refresh(context)
        }

        private fun refresh(context: Context) {
            val manager = AppWidgetManager.getInstance(context)
            val widget = ComponentName(context, FlowdoWidget::class.java)
            if (manager.getAppWidgetIds(widget).isEmpty()) return

            val now = System.currentTimeMillis()
            val moments = load(context)
            val current = moments.lastOrNull { it.getLong("from") <= now } ?: moments.firstOrNull()
            manager.updateAppWidget(widget, draw(context, current, now))

            val nextMoment = moments.map { it.getLong("from") }.firstOrNull { it > now }
            val next = listOfNotNull(nextMoment, nextRingStep(current, now)).minOrNull()
            if (next == null) {
                alarms(context).cancel(nextIntent(context))
            } else {
                wakeAt(context, next)
            }
        }

        private fun load(context: Context): List<JSONObject> {
            val json = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                .getString(KEY, null) ?: return emptyList()
            return try {
                val array = JSONArray(json)
                List(array.length()) { array.getJSONObject(it) }
            } catch (_: JSONException) {
                emptyList()
            }
        }

        /** When the ring has shrunk enough to redraw, or null if it stands still. */
        private fun nextRingStep(moment: JSONObject?, now: Long): Long? {
            val startedAt = moment?.optLong("startedAt") ?: 0L
            val endsAt = moment?.optLong("endsAt") ?: 0L
            if (startedAt <= 0 || endsAt <= now) return null
            val step = maxOf((endsAt - startedAt) / RING_STEPS, MIN_STEP_MS)
            return (now + step).takeIf { it < endsAt }
        }

        /** How much of the phase is left, from 1 down to 0. */
        private fun left(moment: JSONObject?, now: Long): Float {
            val startedAt = moment?.optLong("startedAt") ?: 0L
            val endsAt = moment?.optLong("endsAt") ?: 0L
            val left = if (endsAt > startedAt) {
                (endsAt - now).toDouble() / (endsAt - startedAt)
            } else {
                moment?.optDouble("left", 1.0) ?: 1.0
            }
            return left.coerceIn(0.0, 1.0).toFloat()
        }

        /** White, for the layout to tint: that way it follows the dark theme. */
        private fun ring(left: Float): Bitmap {
            val bitmap = Bitmap.createBitmap(RING_PX, RING_PX, Bitmap.Config.ARGB_8888)
            val canvas = Canvas(bitmap)
            val line = RING_PX * 0.085f
            val paint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
                style = Paint.Style.STROKE
                strokeWidth = line
                strokeCap = Paint.Cap.ROUND
            }
            val edge = line / 2
            val far = RING_PX - edge
            paint.color = Color.argb(46, 255, 255, 255)
            canvas.drawOval(edge, edge, far, far, paint)
            if (left > 0) {
                paint.color = Color.WHITE
                canvas.drawArc(edge, edge, far, far, -90f, 360 * left, false, paint)
            }
            return bitmap
        }

        private fun draw(context: Context, moment: JSONObject?, now: Long): RemoteViews {
            val views = RemoteViews(context.packageName, R.layout.flowdo_widget)
            // Before the app has run once there is nothing to go by.
            val label = moment?.getString("label") ?: "Flowdo"
            val title = moment?.optString("title").orEmpty()
            val time = moment?.optString("time").orEmpty()
            val endsAt = moment?.optLong("endsAt") ?: 0L
            val isBreak = moment?.optBoolean("isBreak") ?: false
            val running = endsAt > 0
            val idle = !running && time.isEmpty()

            fun show(id: Int, visible: Boolean) =
                views.setViewVisibility(id, if (visible) View.VISIBLE else View.GONE)

            show(R.id.widget_idle, idle)
            show(R.id.widget_session, !idle)
            show(R.id.widget_focus, !idle && !isBreak)
            show(R.id.widget_break, !idle && isBreak)
            show(R.id.widget_focus_ring, !isBreak)
            show(R.id.widget_break_ring, isBreak)
            show(R.id.widget_countdown, running)
            show(R.id.widget_paused, !running)
            show(R.id.widget_title, title.isNotEmpty())
            views.setInt(
                R.id.widget_root,
                "setBackgroundResource",
                if (isBreak) R.drawable.widget_break_background else R.drawable.widget_focus_background,
            )
            if (!idle) {
                views.setImageViewBitmap(
                    if (isBreak) R.id.widget_break_ring else R.id.widget_focus_ring,
                    ring(left(moment, now)),
                )
            }
            views.setTextViewText(R.id.widget_idle_label, label)
            views.setTextViewText(R.id.widget_focus, label)
            views.setTextViewText(R.id.widget_break, label)
            views.setTextViewText(R.id.widget_paused, time)
            views.setTextViewText(R.id.widget_title, title)
            // Counts by itself, so nothing has to wake up every second. It
            // rounds down where the app rounds up, hence the extra bit.
            views.setChronometer(
                R.id.widget_countdown,
                SystemClock.elapsedRealtime() + (endsAt - now) + 999,
                null,
                running,
            )
            views.setOnClickPendingIntent(R.id.widget_root, openIntent(context))
            return views
        }

        /**
         * Redraws at [at]. Not a wake-up alarm: with the screen off nobody is
         * looking, and it goes off as soon as the phone wakes.
         */
        private fun wakeAt(context: Context, at: Long) {
            val alarms = alarms(context)
            val exact = Build.VERSION.SDK_INT < Build.VERSION_CODES.S || alarms.canScheduleExactAlarms()
            if (exact) {
                alarms.setExact(AlarmManager.RTC, at, nextIntent(context))
            } else {
                alarms.set(AlarmManager.RTC, at, nextIntent(context))
            }
        }

        private fun alarms(context: Context) =
            context.getSystemService(Context.ALARM_SERVICE) as AlarmManager

        private fun nextIntent(context: Context) = PendingIntent.getBroadcast(
            context,
            0,
            Intent(context, FlowdoWidget::class.java).setAction(ACTION_NEXT),
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )

        private fun openIntent(context: Context) = PendingIntent.getActivity(
            context,
            0,
            Intent(Intent.ACTION_VIEW, Uri.parse("flowdo://app/widget"))
                .setClass(context, MainActivity::class.java)
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK),
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
    }
}
