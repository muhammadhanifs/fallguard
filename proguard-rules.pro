plugins {
    id 'com.android.application'
    id 'com.google.gms.google-services'
}

android {
    namespace 'com.example.fallguard'
    compileSdk 36

    defaultConfig {
        applicationId "com.example.fallguard"
        minSdk 24
        targetSdk 34
        versionCode 1
        versionName "1.0"
    }

    buildTypes {
        release {
            minifyEnabled false
        }
    }

    compileOptions {
        sourceCompatibility JavaVersion.VERSION_1_8
        targetCompatibility JavaVersion.VERSION_1_8
    }

    // Penting! Agar MQTT bisa berjalan
    packagingOptions {
        exclude 'META-INF/INDEX.LIST'
        exclude 'META-INF/io.netty.versions.properties'
    }
}

dependencies {
    implementation 'androidx.appcompat:appcompat:1.6.1'
    implementation 'com.google.android.material:material:1.11.0'
    implementation 'androidx.constraintlayout:constraintlayout:2.1.4'

    // MQTT - untuk terima data dari cloud server
    implementation 'org.eclipse.paho:org.eclipse.paho.client.mqttv3:1.2.5'

    // HTTP Request (opsional, jika pakai REST API)
    implementation 'com.squareup.okhttp3:okhttp:4.12.0'

    // Firebase BoM (Bill of Materials)
    implementation platform('com.google.firebase:firebase-bom:34.12.0')

    // Firebase Realtime Database
    implementation 'com.google.firebase:firebase-database'
    implementation libs.activity
}
