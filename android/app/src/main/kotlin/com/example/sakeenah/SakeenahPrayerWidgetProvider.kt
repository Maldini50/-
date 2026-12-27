package com.example.sakeenah

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.Intent
import android.content.SharedPreferences
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetProvider

class SakeenahPrayerWidgetProvider : HomeWidgetProvider() {
    override fun onUpdate(context: Context, appWidgetManager: AppWidgetManager, appWidgetIds: IntArray, widgetData: SharedPreferences) {
        for (widgetId in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.sakeenah_prayer_widget).apply {
                setTextViewText(R.id.tv_next_name, "الصلاة القادمة: ${widgetData.getString("next_prayer_name", "الفجر")}")
                setTextViewText(R.id.tv_next_time, widgetData.getString("next_prayer_time", "--:--"))
                setTextViewText(R.id.tv_countdown, widgetData.getString("countdown", "00:00:00"))
                setTextViewText(R.id.tv_city, widgetData.getString("city_label", "سكينة"))
                setTextViewText(R.id.tv_daily_ayah, widgetData.getString("daily_ayah", "أَلَا بِذِكْرِ اللَّهِ تَطْمَئِنُّ الْقُلُوبُ"))
                val intent = Intent(context, MainActivity::class.java)
                val pi = PendingIntent.getActivity(context, 0, intent, PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE)
                setOnClickPendingIntent(R.id.widget_root, pi)
            }
            appWidgetManager.updateAppWidget(widgetId, views)
        }
    }
}
