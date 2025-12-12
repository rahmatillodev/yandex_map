package com.example.maps

import android.app.Application
import com.yandex.mapkit.MapKitFactory

class MainApplication : Application() {
    override fun onCreate() {
        super.onCreate()
        MapKitFactory.setLocale("en_US") // tilni sozlash, ixtiyoriy
        MapKitFactory.setApiKey("5a544003-79a1-4212-b06d-54a552c782c4") // sizning API Key
    }
}
